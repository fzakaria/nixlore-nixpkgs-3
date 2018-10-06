From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] black: 18.6b4 -> 18.9b0
Date: Sat, 06 Oct 2018 13:10:33 +0000
Message-ID: <47914.c427572526@nixpkgs.nixlore.dev>
In-Reply-To: <47914@nixpkgs.nixlore.dev>
References: <47914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47914#issuecomment-427572526
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47914&attempt_id=edf2292b-eff6-4cb8-8010-c6953d6e7caf)

Attempted: python36Packages.black, python36Packages.pyls-black

Partial log (click to expand)
```
Successfully installed pyls-black-0.2.1
/build/source
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/vcxz79wm52w5yxibchsynbrjf7yx0840-python3.6-pyls-black-0.2.1
strip is /nix/store/428gs2z4b8f9byvghzlpbjwjb3a7jwxx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/vcxz79wm52w5yxibchsynbrjf7yx0840-python3.6-pyls-black-0.2.1/lib
patching script interpreter paths in /nix/store/vcxz79wm52w5yxibchsynbrjf7yx0840-python3.6-pyls-black-0.2.1
checking for references to /build in /nix/store/vcxz79wm52w5yxibchsynbrjf7yx0840-python3.6-pyls-black-0.2.1...
/nix/store/nanx4wp3qm0sfjlcfcwblxk4qrsfrr30-python3.6-black-18.9b0
/nix/store/vcxz79wm52w5yxibchsynbrjf7yx0840-python3.6-pyls-black-0.2.1
```
