From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] Provide all the binaries needed by the vim-go plugin
Date: Sun, 04 Nov 2018 17:26:18 +0000
Message-ID: <49669.c435688706@nixpkgs.nixlore.dev>
In-Reply-To: <49669@nixpkgs.nixlore.dev>
References: <49669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49669#issuecomment-435688706
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49669&attempt_id=594cf206-cd6c-43e9-9295-212da246ad85)

Attempted: asmfmt, deadcode, errcheck, go-check, go-tools, goconst, gocyclo, gogetdoc, gometalinter, gosec, iferr, impl, ineffassign, interfacer, maligned, reftools, unconvert

The following builds were skipped because they don't evaluate on aarch64-linux: vimPlugins.vim-go

Partial log (click to expand)
```
/nix/store/8dvmf8l5xrs820r6fplg44qxqx82aib3-gogetdoc-unstable-2018-10-25-bin
/nix/store/r897rapc6mlrq3x40p85l9gl1jp0nak8-gometalinter-2.0.11-bin
/nix/store/dwdkmwi09lj5glxh5ig1xxp3kaqyrhjm-gosec-1.1.0-bin
/nix/store/qmb1pvcil1qp9njq4xf76df27z9wldzm-iferr-unstable-2018-06-15-bin
/nix/store/zzh7a3dqp6lrkg9hk7gjkksq3vydkdha-impl-unstable-2018-02-27-bin
/nix/store/44fqwaw5zc4h2hlc8dg9317c07gmwxrw-ineffassign-unstable-2018-09-09-bin
/nix/store/pwn87nfqwn3ym88f9ax2ynddg1gd3b7v-interfacer-unstable-2018-08-31-bin
/nix/store/sd7wd68iipdaxdz0zlqqli9x54v80pcy-maligned-unstable-2018-07-07-bin
/nix/store/yj4yj1clms0vdp7rf7v183dbmk4j0xhk-reftools-unstable-2018-09-14-bin
/nix/store/fxq0mvlk87j3ibsvfhjfl2hl2jjdcajg-unconvert-unstable-2018-07-03-bin
```
