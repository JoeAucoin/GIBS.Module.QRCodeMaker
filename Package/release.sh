#!/bin/bash
set -e
cd -- "$(dirname -- "$0")"

TargetFramework=${1:?Target framework is required.}
ProjectName=${2:?Project name is required.}
PackageVersion=${3:?Package version is required.}

rm -f -- "$ProjectName".*.nupkg
nuget pack "$ProjectName.nuspec" -Version "$PackageVersion" -Properties "targetframework=$TargetFramework;projectname=$ProjectName"
if [ "${4:-false}" != "true" ]; then
    echo "Release package created locally. Framework deployment is disabled."
    exit 0
fi
cp -f "$ProjectName.$PackageVersion.nupkg" "../../oqtane.framework/Oqtane.Server/Packages/"