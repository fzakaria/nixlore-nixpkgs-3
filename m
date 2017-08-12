From: "lukateras" <lukateras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: libobjc2 fails to build on NixOS unstable
Date: Sat, 12 Aug 2017 12:41:51 +0000
Message-ID: <28192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/28192
X-GitHub-Login: lukateras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://gist.github.com/yegortimoshenko/f9b2d8d610a7fef02bff042bee739d88

To reproduce, build `libobjc2` or `unar`.

## Technical details

* System: 17.09pre111447.a7c8f5e419 (Hummingbird)
* Nix version: nix-env (Nix) 1.11.13
* Nixpkgs version: "17.09pre112691.abdb58e407"
* Sandboxing enabled: false

---
GitHub: https://github.com/NixOS/nixpkgs/issues/28192
