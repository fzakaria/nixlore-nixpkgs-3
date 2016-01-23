From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `hyperlinkSource = false` doesn't seem to be working
Date: Sat, 23 Jan 2016 09:50:11 +0000
Message-ID: <12567@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12567
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

See my commented out code at https://github.com/forked-upstream-packages-for-ghcjs/ghcjs/blob/nix/default.nix#L36-L39.

Moreover, wouldn't it be less rebuilding to always use `haskelPackages.hscolour` for this? Or are we worried it might be too old to support some new syntax in a bleeding-edge package set?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/12567
