From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ksonnet: init at 0.11.0
Date: Tue, 17 Jul 2018 13:04:49 +0000
Message-ID: <43644.c405574408@nixpkgs.nixlore.dev>
In-Reply-To: <43644@nixpkgs.nixlore.dev>
References: <43644@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43644#issuecomment-405574408
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43644&attempt_id=a7b585c8-4ec8-4f75-8140-edd24a694da1)

Attempted: ksonnet

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/j71gyc58hvfbid3r1pn25w9bpdlsivbg-ksonnet-0.11.0-bin
shrinking /nix/store/j71gyc58hvfbid3r1pn25w9bpdlsivbg-ksonnet-0.11.0-bin/bin/ks
shrinking /nix/store/j71gyc58hvfbid3r1pn25w9bpdlsivbg-ksonnet-0.11.0-bin/bin/generate
strip is /nix/store/90vmpr41dzsx350k5argycaf693hnl1l-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/j71gyc58hvfbid3r1pn25w9bpdlsivbg-ksonnet-0.11.0-bin/bin 
patching script interpreter paths in /nix/store/j71gyc58hvfbid3r1pn25w9bpdlsivbg-ksonnet-0.11.0-bin
checking for references to /tmp/nix-build-ksonnet-0.11.0.drv-0 in /nix/store/j71gyc58hvfbid3r1pn25w9bpdlsivbg-ksonnet-0.11.0-bin...
strip is /nix/store/90vmpr41dzsx350k5argycaf693hnl1l-binutils-2.30/bin/strip
/nix/store/j71gyc58hvfbid3r1pn25w9bpdlsivbg-ksonnet-0.11.0-bin
```
