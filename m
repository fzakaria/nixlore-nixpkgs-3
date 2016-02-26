From: "doshitan" <doshitan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] ec2-data: ensure providing a SSH host key is actually optional
Date: Fri, 26 Feb 2016 02:49:47 +0000
Message-ID: <13472@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13472
X-GitHub-Login: doshitan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Things done:
- [ ] Tested via `nix.useChroot`. N/A?
- [x] Built on platform(s): Linux x86_64
- [ ] Tested compilation of all pkgs that depend on this change. N/A?
- [x] Tested execution of binary products.
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

Deployed a new EC2 instance with the change.
###### Extra

27016659046a8f8e7b4fd61ecbceaf9f5e306258 broke this. @teh [made a note about it on the commit](https://github.com/NixOS/nixpkgs/commit/27016659046a8f8e7b4fd61ecbceaf9f5e306258#commitcomment-16117296).

cc @edolstra

---
GitHub: https://github.com/NixOS/nixpkgs/pull/13472
base-commit: b9db67d8e255d86ea70e4015f4bf08e9c45ec99a
