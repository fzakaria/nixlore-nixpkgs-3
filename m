From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ZHF 18.09: fix crypsetup build with python enabled.
Date: Mon, 10 Sep 2018 09:16:42 +0000
Message-ID: <46468.c419845212@nixpkgs.nixlore.dev>
In-Reply-To: <46468@nixpkgs.nixlore.dev>
References: <46468@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46468#issuecomment-419845212
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46468&attempt_id=6615fbe4-258c-4389-92fc-ff360c5a178a)

Attempted: cryptsetup, pythonPackages.blivet

Partial log (click to expand)
```
Successfully installed blivet-0.67
/build/source
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/774wli73h7riva6y1x2yx6nac7gxlmcb-python2.7-blivet-0.67
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/774wli73h7riva6y1x2yx6nac7gxlmcb-python2.7-blivet-0.67/lib
patching script interpreter paths in /nix/store/774wli73h7riva6y1x2yx6nac7gxlmcb-python2.7-blivet-0.67
checking for references to /build in /nix/store/774wli73h7riva6y1x2yx6nac7gxlmcb-python2.7-blivet-0.67...
/nix/store/xiyj95x904m8szk42ic3fxnil385iaza-cryptsetup-2.0.4
/nix/store/774wli73h7riva6y1x2yx6nac7gxlmcb-python2.7-blivet-0.67
```
