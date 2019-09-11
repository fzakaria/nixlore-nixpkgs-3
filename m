From: "yorickvP" <yorickvP@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: getent, getconf fail to build with musl
Date: Wed, 11 Sep 2019 06:45:33 +0000
Message-ID: <68482@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/68482
X-GitHub-Login: yorickvP
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
When building with musl, the netbsd getent and getconf fail. It would probably be more elegant to use [the versions that are included with alpine](https://github.com/alpinelinux/aports/tree/master/main/musl).

**To Reproduce**
Steps to reproduce the behavior:
1. `nix build pkgs.pkgsCross.musl64.getent`

Current attempt: https://gist.github.com/yorickvP/be90114b26384c671c2ce69009f01fed

@dtzWill @domenkozar @shlevy @rasendubi

---
GitHub: https://github.com/NixOS/nixpkgs/issues/68482
