#!/bin/bash
set -e
cd -- "$(dirname -- "$0")"

if [ "${3:-false}" != "true" ]; then
    echo "Framework deployment is disabled."
    exit 0
fi
TargetFramework=${1:?Target framework is required.}
ProjectName=${2:?Project name is required.}

for Project in Client Server Shared; do
    cp -f "../$Project/bin/Debug/$TargetFramework/$ProjectName.$Project.Oqtane.dll" "../../oqtane.framework/Oqtane.Server/bin/Debug/$TargetFramework/"
    cp -f "../$Project/bin/Debug/$TargetFramework/$ProjectName.$Project.Oqtane.pdb" "../../oqtane.framework/Oqtane.Server/bin/Debug/$TargetFramework/"
done
cp -f "../Server/bin/Debug/$TargetFramework/QRCoder.dll" "../../oqtane.framework/Oqtane.Server/bin/Debug/$TargetFramework/"
cp -rf ../Server/wwwroot/. "../../oqtane.framework/Oqtane.Server/wwwroot/"