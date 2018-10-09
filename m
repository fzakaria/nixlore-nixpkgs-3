From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] prometheus-alertmanager: 0.15.1 -> 0.15.2
Date: Tue, 09 Oct 2018 21:37:32 +0000
Message-ID: <48121.c428361738@nixpkgs.nixlore.dev>
In-Reply-To: <48121@nixpkgs.nixlore.dev>
References: <48121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48121#issuecomment-428361738
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48121&attempt_id=385aaaac-df1f-4b0a-9d38-4b2a7194972c)

Attempted: prometheus-alertmanager

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/w83ld54679v417lqwkpw4cib6135nnls-alertmanager-0.15.2-bin
shrinking /nix/store/w83ld54679v417lqwkpw4cib6135nnls-alertmanager-0.15.2-bin/bin/alertmanager
shrinking /nix/store/w83ld54679v417lqwkpw4cib6135nnls-alertmanager-0.15.2-bin/bin/amtool
strip is /nix/store/428gs2z4b8f9byvghzlpbjwjb3a7jwxx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/w83ld54679v417lqwkpw4cib6135nnls-alertmanager-0.15.2-bin/bin
patching script interpreter paths in /nix/store/w83ld54679v417lqwkpw4cib6135nnls-alertmanager-0.15.2-bin
checking for references to /build in /nix/store/w83ld54679v417lqwkpw4cib6135nnls-alertmanager-0.15.2-bin...
strip is /nix/store/428gs2z4b8f9byvghzlpbjwjb3a7jwxx-binutils-2.30/bin/strip
/nix/store/w83ld54679v417lqwkpw4cib6135nnls-alertmanager-0.15.2-bin
```
