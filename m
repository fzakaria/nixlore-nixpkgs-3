From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] icoutils: 0.31.3 -> 0.32.2
Date: Fri, 09 Mar 2018 03:15:32 +0000
Message-ID: <36597.c371700735@nixpkgs.nixlore.dev>
In-Reply-To: <36597@nixpkgs.nixlore.dev>
References: <36597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36597#issuecomment-371700735
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36597&attempt_id=1676260c-3de9-4eba-a385-34a3887e0976)

Partial log (click to expand)
```
shrinking /nix/store/kv88dqnjgpv25xgdkqmwnhjlabcq8rw6-icoutils-0.32.2/bin/wrestool
shrinking /nix/store/kv88dqnjgpv25xgdkqmwnhjlabcq8rw6-icoutils-0.32.2/bin/icotool
gzipping man pages under /nix/store/kv88dqnjgpv25xgdkqmwnhjlabcq8rw6-icoutils-0.32.2/share/man/
strip is /nix/store/lvx1acn1ig1j2km8jds5x3ggh3f2wa8v-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/kv88dqnjgpv25xgdkqmwnhjlabcq8rw6-icoutils-0.32.2/bin
patching script interpreter paths in /nix/store/kv88dqnjgpv25xgdkqmwnhjlabcq8rw6-icoutils-0.32.2
/nix/store/kv88dqnjgpv25xgdkqmwnhjlabcq8rw6-icoutils-0.32.2/bin/.genresscript-wrapped: interpreter directive changed from " /usr/bin/perl -w" to "/nix/store/g1naqig0jxakwmf8688d95xfm8xch4dm-perl-5.24.3/bin/perl -w"
/nix/store/kv88dqnjgpv25xgdkqmwnhjlabcq8rw6-icoutils-0.32.2/bin/.extresso-wrapped: interpreter directive changed from " /usr/bin/perl -w" to "/nix/store/g1naqig0jxakwmf8688d95xfm8xch4dm-perl-5.24.3/bin/perl -w"
checking for references to /build in /nix/store/kv88dqnjgpv25xgdkqmwnhjlabcq8rw6-icoutils-0.32.2...
/nix/store/kv88dqnjgpv25xgdkqmwnhjlabcq8rw6-icoutils-0.32.2
```
