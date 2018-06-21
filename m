From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clightning: init at 0.6rc1
Date: Thu, 21 Jun 2018 13:41:25 +0000
Message-ID: <42318.c399107447@nixpkgs.nixlore.dev>
In-Reply-To: <42318@nixpkgs.nixlore.dev>
References: <42318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42318#issuecomment-399107447
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42318&attempt_id=fbbf60ce-a465-4814-b866-1d41322c3699)

Attempted: clightning

Partial log (click to expand)
```
shrinking /nix/store/rq0gzk0qfamyiz4cvj8v5vdmf8yvaj64-clightning-0.6rc1/libexec/c-lightning/lightning_hsmd
shrinking /nix/store/rq0gzk0qfamyiz4cvj8v5vdmf8yvaj64-clightning-0.6rc1/libexec/c-lightning/lightning_gossipd
shrinking /nix/store/rq0gzk0qfamyiz4cvj8v5vdmf8yvaj64-clightning-0.6rc1/bin/lightning-cli
shrinking /nix/store/rq0gzk0qfamyiz4cvj8v5vdmf8yvaj64-clightning-0.6rc1/bin/lightningd
gzipping man pages under /nix/store/rq0gzk0qfamyiz4cvj8v5vdmf8yvaj64-clightning-0.6rc1/share/man/
strip is /nix/store/4mf2xm9p32lzrim927yk92xhx35yaz62-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/rq0gzk0qfamyiz4cvj8v5vdmf8yvaj64-clightning-0.6rc1/libexec  /nix/store/rq0gzk0qfamyiz4cvj8v5vdmf8yvaj64-clightning-0.6rc1/bin
patching script interpreter paths in /nix/store/rq0gzk0qfamyiz4cvj8v5vdmf8yvaj64-clightning-0.6rc1
checking for references to /build in /nix/store/rq0gzk0qfamyiz4cvj8v5vdmf8yvaj64-clightning-0.6rc1...
/nix/store/rq0gzk0qfamyiz4cvj8v5vdmf8yvaj64-clightning-0.6rc1
```
