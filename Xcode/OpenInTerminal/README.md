# From Xcode to Terminal in one shortcut! 🚀

Press **⌃⌘T** in Xcode to open Terminal in your project folder. I use this to run my Vapor app without navigating through Finder.

[Follow the six-page illustrated guide](Xcode-Terminal.pdf) · [View the script](OpenTerminal.sh)

## Set up once

From the ApplePlatformsLab repository root, run the following commands. The copy prompts before replacing an existing script.

```bash
mkdir -p ~/Developer/XcodeScripts
cp -i Xcode/OpenInTerminal/OpenTerminal.sh ~/Developer/XcodeScripts/
chmod +x ~/Developer/XcodeScripts/OpenTerminal.sh
```

1. In Xcode 27, open **Settings → Behaviors → Custom** and click **+**.
2. Name the behavior **Open in Terminal**. Click **Key Binding** and press **Control + Command + T**. Choose another combination if it's taken.
3. Under **Actions**, click **+ → Run script**.
4. Click **No selection**, press **⇧⌘G**, and enter `~/Developer/XcodeScripts/OpenTerminal.sh`. Select the script and click **Done**.

## Try it with Vapor

Open a Swift package in Xcode and press **⌃⌘T**. Run `pwd` and `ls Package.swift` to check the folder. For a trusted executable package, run `swift run`.

## Which folder opens?

The script prefers the workspace path, then the project path, then the working directory. It strips Xcode's internal project workspace and SwiftPM's hidden metadata paths. A standalone workspace opens its containing folder, which may differ from the Git root.

If the shortcut does nothing, try **Xcode → Behaviors → Open in Terminal** to check for a key conflict.

Prabakaran Muthusamy · #GrowWithAI
