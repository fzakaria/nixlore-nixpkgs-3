From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] retdec: bump yaramod dep to fix 2/bison 3.2+
Date: Fri, 16 Nov 2018 15:15:42 +0000
Message-ID: <50458.c439424582@nixpkgs.nixlore.dev>
In-Reply-To: <50458@nixpkgs.nixlore.dev>
References: <50458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50458#issuecomment-439424582
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50458&attempt_id=9c73fa17-b599-4d17-b3d9-1db154e1469a)

Attempted: retdec

Partial log (click to expand)
```
retdec-tests-loader
[  PASSED  ] 65 tests.

retdec-tests-unpacker
[  PASSED  ] 68 tests.

retdec-tests-utils
[  PASSED  ] 350 tests.
warning: module 'colorama' (https://pypi.python.org/pypi/colorama) not found, running without color support
/nix/store/sqp8syn1qdn905i7nvf1nzgncwnj1nnc-retdec-3.2
```
