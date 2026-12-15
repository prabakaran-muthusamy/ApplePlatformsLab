#!/bin/bash
p=${XcodeWorkspacePath:-$XcodeProjectPath}
p=${p:-$PWD}
p=${p%/}
case "$p" in
  */.swiftpm/*)
    dir=${p%/.swiftpm/*} ;;
  *.xcodeproj/project.xcworkspace)
    dir=${p%/*/*} ;;
  *.xcworkspace|*.xcodeproj|*/Package.swift)
    dir=${p%/*} ;;
  *) dir=$p ;;
esac
/usr/bin/open -a Terminal "$dir"
