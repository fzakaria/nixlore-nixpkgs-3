From: "rardiol" <rardiol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: rustUnstable isn't built by hydra
Date: Sun, 26 Jun 2016 18:24:01 +0000
Message-ID: <16526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/16526
X-GitHub-Login: rardiol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

https://hydra.nixos.org/job/nixpkgs/trunk/rustUnstable.rustc.x86_64-linux is not on the jobset ( I think rustBeta isn't either)

https://hydra.nixos.org/job/nixpkgs/trunk/rustc.x86_64-linux is.
### Steps to reproduce

nix-shell -p rustUnstable.rustc
## Technical details
- System: 16.09pre85572.20a8349 (Flounder)
- Nix version: nix-env (Nix) 1.11.2
- Nixpkgs version: "16.09pre85639.453086a"

maintainers    @madjar @cstrahan @wizeman @globin @havvy @wkennington @retrry

---
GitHub: https://github.com/NixOS/nixpkgs/issues/16526
