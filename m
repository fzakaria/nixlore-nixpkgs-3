From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libqmi: 1.20.0 -> 1.20.2
Date: Tue, 21 Aug 2018 17:52:32 +0000
Message-ID: <45206.c414763846@nixpkgs.nixlore.dev>
In-Reply-To: <45206@nixpkgs.nixlore.dev>
References: <45206@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45206#issuecomment-414763846
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45206&attempt_id=f9529072-952a-48a7-bbdf-241a55a3e7ff)

Attempted: modemmanager

Partial log (click to expand)
```
shrinking /nix/store/ccnvkz2fyadw9cchgn64v48nljsnn78q-modem-manager-1.7.990/lib/ModemManager/libmm-plugin-ericsson-mbm.so
shrinking /nix/store/ccnvkz2fyadw9cchgn64v48nljsnn78q-modem-manager-1.7.990/lib/ModemManager/libmm-plugin-telit.so
shrinking /nix/store/ccnvkz2fyadw9cchgn64v48nljsnn78q-modem-manager-1.7.990/lib/ModemManager/libmm-plugin-haier.so
shrinking /nix/store/ccnvkz2fyadw9cchgn64v48nljsnn78q-modem-manager-1.7.990/sbin/ModemManager
gzipping man pages under /nix/store/ccnvkz2fyadw9cchgn64v48nljsnn78q-modem-manager-1.7.990/share/man/
/nix/store/vp40my263xk32f07788srrgl59rycsna-binutils-2.30/bin/strip is /nix/store/vp40my263xk32f07788srrgl59rycsna-binutils-2.30/bin/strip
stripping (with command /nix/store/vp40my263xk32f07788srrgl59rycsna-binutils-2.30/bin/strip and flags -S) in /nix/store/ccnvkz2fyadw9cchgn64v48nljsnn78q-modem-manager-1.7.990/lib  /nix/store/ccnvkz2fyadw9cchgn64v48nljsnn78q-modem-manager-1.7.990/bin  /nix/store/ccnvkz2fyadw9cchgn64v48nljsnn78q-modem-manager-1.7.990/sbin
patching script interpreter paths in /nix/store/ccnvkz2fyadw9cchgn64v48nljsnn78q-modem-manager-1.7.990
checking for references to /build in /nix/store/ccnvkz2fyadw9cchgn64v48nljsnn78q-modem-manager-1.7.990...
moving /nix/store/ccnvkz2fyadw9cchgn64v48nljsnn78q-modem-manager-1.7.990/sbin/* to /nix/store/ccnvkz2fyadw9cchgn64v48nljsnn78q-modem-manager-1.7.990/bin
```
