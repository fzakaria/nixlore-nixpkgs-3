From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] gnash: init at 0.8.11-2017-03-08 [WIP]
Date: Fri, 16 Jun 2017 11:24:05 +0000
Message-ID: <26620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26620
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
We lack a free flash player and a standalone one.

###### Things done

- [x] Tested using sandboxing
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] Linux
- [x] Tested compilation of all pkgs that depend on this change (none)
- [x] Tested execution of all binary files
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

###### Things to do

- [x] enable hardware acceleration 
- [ ] ~~build the browser plugin (firefox)~~
- [ ] fix audio with Gstreamer
- [x] test Qt toolkit

###### Notes

With the Gstreamer backend I could not hear any audio (mp3 source).

About the browser, this plugin is based on XULrunner which, if I understand correctly, is being phased out so I'm not sure whether it still work with recent firefox versions.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/26620
base-commit: 56be4bee34ad4913f5697f6c920090ab5651c668
