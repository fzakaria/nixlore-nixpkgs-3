From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] grafana: 5.2.3 -> 5.2.4
Date: Thu, 13 Sep 2018 17:57:21 +0000
Message-ID: <46617.c421096551@nixpkgs.nixlore.dev>
In-Reply-To: <46617@nixpkgs.nixlore.dev>
References: <46617@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46617#issuecomment-421096551
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46617&attempt_id=86bc6a2b-ef0e-4407-b805-c249c259b225)

Attempted: grafana

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/487kcpa27kmnk497swm8jdzv14zh1dzr-grafana-5.2.4-bin
shrinking /nix/store/487kcpa27kmnk497swm8jdzv14zh1dzr-grafana-5.2.4-bin/bin/build
shrinking /nix/store/487kcpa27kmnk497swm8jdzv14zh1dzr-grafana-5.2.4-bin/bin/grafana-cli
shrinking /nix/store/487kcpa27kmnk497swm8jdzv14zh1dzr-grafana-5.2.4-bin/bin/grafana-server
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/487kcpa27kmnk497swm8jdzv14zh1dzr-grafana-5.2.4-bin/bin
patching script interpreter paths in /nix/store/487kcpa27kmnk497swm8jdzv14zh1dzr-grafana-5.2.4-bin
checking for references to /build in /nix/store/487kcpa27kmnk497swm8jdzv14zh1dzr-grafana-5.2.4-bin...
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
```
