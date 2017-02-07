From: "lesscodeless" <lesscodeless@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: unity3d, chrome-sandbox permissions
Date: Tue, 07 Feb 2017 07:27:12 +0000
Message-ID: <22513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/22513
X-GitHub-Login: lesscodeless
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

/cc @jb55 @abbradar 

## Issue description
When attempting to start `unity-editor` the following message pops up

> Chromium Embedded Framework requires that the file '/nix/store/42118pv09sxwvvfgjx03b9wmvk5h2z0y-unity-editor-5.3.5f1/opt/Unity/Editor/chrome-sandbox' is owned by root and has permissions 4755.

Then the user may choose to press [Exit] or [Quit]. Both options results in the application closing down.


### Steps to reproduce
1. Install `unity3d`
2. Start `unity-editor`


## Technical details
```bash
~ nixos-version 
16.09.git.140ff04 (Flounder)
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/22513
