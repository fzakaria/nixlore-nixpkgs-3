From: "zhenyavinogradov" <zhenyavinogradov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Update to cpio 2.13 removed `--extract-over-symlinks` option
Date: Wed, 04 Dec 2019 14:17:27 +0000
Message-ID: <74984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/74984
X-GitHub-Login: zhenyavinogradov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In update to cpio 2.13 the patch that added `--extract-over-symlinks` option (fetched from github gist) has been removed: https://github.com/NixOS/nixpkgs/commit/fe758f5fa368ebcdc03419c54412dd9abfd76b35

But this option is used in nixpkgs: https://github.com/NixOS/nixpkgs/blob/b6284fd70f7b4435b58fe7f97532454aa23de327/pkgs/build-support/vm/default.nix#L433 So that derivation fails now

---
GitHub: https://github.com/NixOS/nixpkgs/issues/74984
