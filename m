From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libva: 2.0.0 -> 2.1.0
Date: Tue, 27 Feb 2018 06:11:16 +0000
Message-ID: <35812.c368758883@nixpkgs.nixlore.dev>
In-Reply-To: <35812@nixpkgs.nixlore.dev>
References: <35812@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35812#issuecomment-368758883
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35812&attempt_id=62720e31-976f-4c00-a41f-05d1230744dd)

Partial log (click to expand)
```
patching script interpreter paths in /nix/store/0xbyhqx5jshrv4dhys1xcjpm6jj1sgln-libva-2.1.0-dev
checking for references to /tmp/nix-build-libva-2.1.0.drv-0 in /nix/store/0xbyhqx5jshrv4dhys1xcjpm6jj1sgln-libva-2.1.0-dev...
shrinking RPATHs of ELF executables and libraries in /nix/store/kijdcbf02zpw84ifyr473wssng0vmh9y-libva-2.1.0
shrinking /nix/store/kijdcbf02zpw84ifyr473wssng0vmh9y-libva-2.1.0/lib/libva.so.2.100.0
shrinking /nix/store/kijdcbf02zpw84ifyr473wssng0vmh9y-libva-2.1.0/lib/libva-drm.so.2.100.0
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/kijdcbf02zpw84ifyr473wssng0vmh9y-libva-2.1.0/lib 
patching script interpreter paths in /nix/store/kijdcbf02zpw84ifyr473wssng0vmh9y-libva-2.1.0
checking for references to /tmp/nix-build-libva-2.1.0.drv-0 in /nix/store/kijdcbf02zpw84ifyr473wssng0vmh9y-libva-2.1.0...
/nix/store/0xbyhqx5jshrv4dhys1xcjpm6jj1sgln-libva-2.1.0-dev
```
