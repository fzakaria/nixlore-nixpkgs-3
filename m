From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] Provide all the binaries needed by the vim-go plugin
Date: Sun, 04 Nov 2018 17:24:22 +0000
Message-ID: <49669.c435688538@nixpkgs.nixlore.dev>
In-Reply-To: <49669@nixpkgs.nixlore.dev>
References: <49669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49669#issuecomment-435688538
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49669&attempt_id=26200a42-12c6-4b40-9d8f-b8674565cd8f)

Attempted: asmfmt, deadcode, errcheck, go-check, go-tools, goconst, gocyclo, gogetdoc, gometalinter, gosec, iferr, impl, ineffassign, interfacer, maligned, reftools, unconvert, vimPlugins.vim-go

Partial log (click to expand)
```
/nix/store/bxc8rgn3yh560zfakhf1nnmcv22i5yx1-gometalinter-2.0.11-bin
/nix/store/l2xa17z1dsbyqidhyd6dm3gpdswj87vl-gosec-1.1.0-bin
/nix/store/rdik315xpy4xk7w265yxzribznrk7ca8-iferr-unstable-2018-06-15-bin
/nix/store/l9986i22zc17dg86a0ykpkvpp056ahrl-impl-unstable-2018-02-27-bin
/nix/store/f71m2hrs3l7m4aikw009cvnsmzdz5ask-ineffassign-unstable-2018-09-09-bin
/nix/store/9ci2mkqa6cw6qgi0zvg722dij3dax71h-interfacer-unstable-2018-08-31-bin
/nix/store/kgxybca667fnaxm8bfd3qlr0njy94ddp-maligned-unstable-2018-07-07-bin
/nix/store/wgl0pchl0l6hyshxrlrgj3kllglh4wf9-reftools-unstable-2018-09-14-bin
/nix/store/g0c6a18xjy00fs6vgsgj3dh01biviyhf-unconvert-unstable-2018-07-03-bin
/nix/store/26b596vmmlfg5d43skb7vq83393ycm5z-vimplugin-vim-go-2018-10-23
```
