From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python36Packages.djangorestframework: 3.8.2 -> 3.9.0
Date: Fri, 26 Oct 2018 17:59:03 +0000
Message-ID: <49172.c433493161@nixpkgs.nixlore.dev>
In-Reply-To: <49172@nixpkgs.nixlore.dev>
References: <49172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49172#issuecomment-433493161
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49172&attempt_id=98583005-9e8e-4e56-bfeb-9f3877a9754c)

Attempted: python36Packages.djangorestframework

Partial log (click to expand)
```
Processing ./djangorestframework-3.9.0-py2.py3-none-any.whl
Installing collected packages: djangorestframework
Successfully installed djangorestframework-3.9.0
/build/djangorestframework-3.9.0
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/f52qhwkl7mbm43ci2rb523289ihrg7hj-python3.6-djangorestframework-3.9.0
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/f52qhwkl7mbm43ci2rb523289ihrg7hj-python3.6-djangorestframework-3.9.0/lib
patching script interpreter paths in /nix/store/f52qhwkl7mbm43ci2rb523289ihrg7hj-python3.6-djangorestframework-3.9.0
checking for references to /build in /nix/store/f52qhwkl7mbm43ci2rb523289ihrg7hj-python3.6-djangorestframework-3.9.0...
```
