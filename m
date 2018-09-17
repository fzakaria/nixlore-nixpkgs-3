From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] prometheus_2: 2.2.1 -> 2.3.2
Date: Mon, 17 Sep 2018 08:48:55 +0000
Message-ID: <46333.c421931632@nixpkgs.nixlore.dev>
In-Reply-To: <46333@nixpkgs.nixlore.dev>
References: <46333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46333#issuecomment-421931632
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46333&attempt_id=19212cd4-fb5f-478b-83e9-056581564251)

Attempted: prometheus_2

Partial log (click to expand)
```
shrinking /nix/store/m44h5qzf49fa6wwvnhh9njli19zsfjhm-prometheus-2.3.2-bin/bin/promtool
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/m44h5qzf49fa6wwvnhh9njli19zsfjhm-prometheus-2.3.2-bin/bin
patching script interpreter paths in /nix/store/m44h5qzf49fa6wwvnhh9njli19zsfjhm-prometheus-2.3.2-bin
checking for references to /build in /nix/store/m44h5qzf49fa6wwvnhh9njli19zsfjhm-prometheus-2.3.2-bin...
shrinking RPATHs of ELF executables and libraries in /nix/store/53hg46lpincfxzi6rxbkyp51hiri638y-prometheus-2.3.2
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/53hg46lpincfxzi6rxbkyp51hiri638y-prometheus-2.3.2
checking for references to /build in /nix/store/53hg46lpincfxzi6rxbkyp51hiri638y-prometheus-2.3.2...
/nix/store/m44h5qzf49fa6wwvnhh9njli19zsfjhm-prometheus-2.3.2-bin
```
