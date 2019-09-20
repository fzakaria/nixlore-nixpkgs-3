From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Unable to adjust laptop monitor brightness with plasma 5.16
Date: Fri, 20 Sep 2019 11:56:42 +0000
Message-ID: <69150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/69150
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
After the move to plasma 5.16, I am no longer able to adjust the laptop monitor brightness which was fine before on plasma 5.15.

Neither using the shortcut key (Fn-F11/12 on a Lenovo Yoga 2 Pro), nor using the "Battery and Brightness" icon in the system tray.

There used to be a slider under "Battery and Brightness" which could be used in addition to the hotkeys but it is simply missing.

**Metadata**
 - system: `"x86_64-linux"`
 - host os: `Linux 5.2.13, NixOS, 19.09.git.3b071913413M (Loris)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3`
 - channels(root): `""`
 - channels(peter): `"home-manager"`
 - nixpkgs: `/home/peter/src/active/nixpkgs_unstable`


Cc: @ttuegel @dtzWill @bkchr

---
GitHub: https://github.com/NixOS/nixpkgs/issues/69150
