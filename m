From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gomodifytags: unstable-2017-12-14 -> unstable-2018-09-14
Date: Fri, 28 Sep 2018 18:07:57 +0000
Message-ID: <47467.c425520421@nixpkgs.nixlore.dev>
In-Reply-To: <47467@nixpkgs.nixlore.dev>
References: <47467@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47467#issuecomment-425520421
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47467&attempt_id=284fa728-1bc2-4c8b-af14-48577ab5b86c)

Attempted: gomodifytags

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/vrlvra4wv063xgk3ihd275pvhyk7k4hw-gomodifytags-unstable-2018-09-14-bin
shrinking /nix/store/vrlvra4wv063xgk3ihd275pvhyk7k4hw-gomodifytags-unstable-2018-09-14-bin/bin/gomodifytags
cannot find section .dynamic
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/vrlvra4wv063xgk3ihd275pvhyk7k4hw-gomodifytags-unstable-2018-09-14-bin/bin
patching script interpreter paths in /nix/store/vrlvra4wv063xgk3ihd275pvhyk7k4hw-gomodifytags-unstable-2018-09-14-bin
checking for references to /build in /nix/store/vrlvra4wv063xgk3ihd275pvhyk7k4hw-gomodifytags-unstable-2018-09-14-bin...
cannot find section .dynamic
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
/nix/store/vrlvra4wv063xgk3ihd275pvhyk7k4hw-gomodifytags-unstable-2018-09-14-bin
```
