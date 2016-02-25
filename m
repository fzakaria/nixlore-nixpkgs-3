From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] xerces-c: 3.1.1 -> 3.1.3
Date: Thu, 25 Feb 2016 17:29:47 +0000
Message-ID: <13454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13454
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Xerces has had many bugfixes between 3.1.1 and 3.1.3, including a recent buffer overflow. This update is binary compatible with 3.1.1, and should be backported to 15.09.

http://seclists.org/oss-sec/2016/q1/4392
###### Things done:
- [X] Tested via `nix.useChroot`.
- [X] Built on platform(s): linux x86 64.
- [X] Tested compilation of all pkgs that depend on this change.
- [ ] Tested execution of binary products.
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/13454
base-commit: 77d11ec577810c827f4ee9053d01320c031abe66
