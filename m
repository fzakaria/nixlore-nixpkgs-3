From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xqilla: 2.3.3 -> 2.3.4
Date: Thu, 17 May 2018 05:55:32 +0000
Message-ID: <40628.c389753347@nixpkgs.nixlore.dev>
In-Reply-To: <40628@nixpkgs.nixlore.dev>
References: <40628@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40628#issuecomment-389753347
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40628&attempt_id=fcf9b780-c117-49d6-b3bd-4378e48ab056)

Attempted: xqilla

Partial log (click to expand)
```
  /nix/store/r8bx3qf1bpncb14i9gzma4vr089pc3pv-bash-4.4-p19/bin/bash ./libtool   --mode=install /nix/store/5lkrw9dnsgy62qm1ampvww1c5n1pdm4b-coreutils-8.29/bin/install -c xqilla '/nix/store/vmzj15br09m9hv89s4nyxdjylrnfl8g6-xqilla-2.3.4/bin'
libtool: install: /nix/store/5lkrw9dnsgy62qm1ampvww1c5n1pdm4b-coreutils-8.29/bin/install -c .libs/xqilla /nix/store/vmzj15br09m9hv89s4nyxdjylrnfl8g6-xqilla-2.3.4/bin/xqilla
make[2]: Nothing to be done for 'install-data-am'.
make[2]: Leaving directory '/private/tmp/nix-build-xqilla-2.3.4.drv-0/XQilla-2.3.4'
make[1]: Leaving directory '/private/tmp/nix-build-xqilla-2.3.4.drv-0/XQilla-2.3.4'
post-installation fixup
strip is /nix/store/kdff2gim6417493yha769kh00n63lnrw-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/vmzj15br09m9hv89s4nyxdjylrnfl8g6-xqilla-2.3.4/lib  /nix/store/vmzj15br09m9hv89s4nyxdjylrnfl8g6-xqilla-2.3.4/bin
patching script interpreter paths in /nix/store/vmzj15br09m9hv89s4nyxdjylrnfl8g6-xqilla-2.3.4
/nix/store/vmzj15br09m9hv89s4nyxdjylrnfl8g6-xqilla-2.3.4
```
