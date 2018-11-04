From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] Provide all the binaries needed by the vim-go plugin
Date: Sun, 04 Nov 2018 17:22:51 +0000
Message-ID: <49669.c435688424@nixpkgs.nixlore.dev>
In-Reply-To: <49669@nixpkgs.nixlore.dev>
References: <49669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49669#issuecomment-435688424
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49669&attempt_id=0d4dcf13-ee23-4d58-81b9-097367de8829)

Attempted: asmfmt, deadcode, errcheck, go-check, go-tools, goconst, gocyclo, gogetdoc, gometalinter, gosec, iferr, impl, ineffassign, interfacer, maligned, reftools, unconvert, vimPlugins.vim-go

Partial log (click to expand)
```
/nix/store/q7dx24481vanmh8mw8aaclfvnj28fxxv-gometalinter-2.0.11-bin
/nix/store/6ga4s4vxg7ns14s2gfhmpmlr99hak8qy-gosec-1.1.0-bin
/nix/store/0paz426p9jnmlgbsl2lqy1l6sdkc34ws-iferr-unstable-2018-06-15-bin
/nix/store/cc63rixcsyisvm8gmnqg7cqs9avnynwi-impl-unstable-2018-02-27-bin
/nix/store/ks9w7hx7gxhfdak33qi6dv826xb111jd-ineffassign-unstable-2018-09-09-bin
/nix/store/8n4fkrk4imrfgn56rw1nkb8pqmaq8rkn-interfacer-unstable-2018-08-31-bin
/nix/store/lc5vlna36dxrq93pr6pvprywfb8rf0zr-maligned-unstable-2018-07-07-bin
/nix/store/zyrhw9gmcfg3pbdfk8s423a9y524wr72-reftools-unstable-2018-09-14-bin
/nix/store/a3vsyqys55vrx0lkcdz82v8r0qfza091-unconvert-unstable-2018-07-03-bin
/nix/store/j1pzmwkw5cb9ps6w0mvlfrzfsyh3wmxy-vimplugin-vim-go-2018-10-23
```
