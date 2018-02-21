From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] iperf3: remove upstreamed patches and workarounds (musl)
Date: Wed, 21 Feb 2018 18:50:34 +0000
Message-ID: <35284.c367430485@nixpkgs.nixlore.dev>
In-Reply-To: <35284@nixpkgs.nixlore.dev>
References: <35284@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35284#issuecomment-367430485
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35284&attempt_id=f3544980-54b8-4919-be3d-4605b99311c2)

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/ankb383amz896wcfh20nsxcbahc6ljmq-iperf-3.4
shrinking /nix/store/ankb383amz896wcfh20nsxcbahc6ljmq-iperf-3.4/lib/libiperf.so.0.0.0
shrinking /nix/store/ankb383amz896wcfh20nsxcbahc6ljmq-iperf-3.4/bin/iperf3
gzipping man pages under /nix/store/ankb383amz896wcfh20nsxcbahc6ljmq-iperf-3.4/share/man/
strip is /nix/store/adidfx4pa7vmvby0gjqqmiwg2x49yr27-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/ankb383amz896wcfh20nsxcbahc6ljmq-iperf-3.4/lib  /nix/store/ankb383amz896wcfh20nsxcbahc6ljmq-iperf-3.4/bin
patching script interpreter paths in /nix/store/ankb383amz896wcfh20nsxcbahc6ljmq-iperf-3.4
/nix/store/ankb383amz896wcfh20nsxcbahc6ljmq-iperf-3.4
checking for references to /build in /nix/store/ankb383amz896wcfh20nsxcbahc6ljmq-iperf-3.4...
```
