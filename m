From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python.pkgs.pytest-fixture-config: disable tests
Date: Tue, 04 Sep 2018 19:24:14 +0000
Message-ID: <46021.c418487888@nixpkgs.nixlore.dev>
In-Reply-To: <46021@nixpkgs.nixlore.dev>
References: <46021@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46021#issuecomment-418487888
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46021&attempt_id=61933559-87a8-4cb1-b369-98976fc3ae38)

Attempted: python27Packages.pytest-fixture-config, python36Packages.pytest-fixture-config

Partial log (click to expand)
```
Successfully installed pytest-fixture-config-1.3.0
/build/pytest-fixture-config-1.3.0
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/lc8ynkjiaxlwb2rc5p4qkvm7f108f9gn-python3.6-pytest-fixture-config-1.3.0
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/lc8ynkjiaxlwb2rc5p4qkvm7f108f9gn-python3.6-pytest-fixture-config-1.3.0/lib
patching script interpreter paths in /nix/store/lc8ynkjiaxlwb2rc5p4qkvm7f108f9gn-python3.6-pytest-fixture-config-1.3.0
checking for references to /build in /nix/store/lc8ynkjiaxlwb2rc5p4qkvm7f108f9gn-python3.6-pytest-fixture-config-1.3.0...
/nix/store/3yr3xib2fq5xacz8z0kvs12fafa87nrd-python2.7-pytest-fixture-config-1.3.0
/nix/store/lc8ynkjiaxlwb2rc5p4qkvm7f108f9gn-python3.6-pytest-fixture-config-1.3.0
```
