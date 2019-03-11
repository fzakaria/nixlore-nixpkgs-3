From: "abathur" <abathur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: relax platform definition for smenu?
Date: Mon, 11 Mar 2019 16:07:20 +0000
Message-ID: <57410@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/57410
X-GitHub-Login: abathur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Smenu](../blob/master/pkgs/tools/misc/smenu/default.nix) is currently set to just `platforms.linux`, but I was able to build it fine with `allowUnsupportedSystem = true` on macos (10.14.3) and haven't run into any issues running very basic commands so far.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/57410
