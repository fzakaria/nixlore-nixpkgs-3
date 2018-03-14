From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doitlive: init at 3.0.3
Date: Wed, 14 Mar 2018 19:03:17 +0000
Message-ID: <34361.c373139018@nixpkgs.nixlore.dev>
In-Reply-To: <34361@nixpkgs.nixlore.dev>
References: <34361@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34361#issuecomment-373139018
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.34361&attempt_id=bd8e7dfd-4f5e-4875-bc20-79b054e685dd)

Attempted: doitlive

Partial log (click to expand)
```
Successfully installed doitlive-3.0.3
/tmp/nix-build-doitlive-3.0.3.drv-0/doitlive-3.0.3
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/a5d3bqg4rq0zgw9rgb271kb12z32ffgz-doitlive-3.0.3
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/a5d3bqg4rq0zgw9rgb271kb12z32ffgz-doitlive-3.0.3/lib  /nix/store/a5d3bqg4rq0zgw9rgb271kb12z32ffgz-doitlive-3.0.3/bin 
patching script interpreter paths in /nix/store/a5d3bqg4rq0zgw9rgb271kb12z32ffgz-doitlive-3.0.3
checking for references to /tmp/nix-build-doitlive-3.0.3.drv-0 in /nix/store/a5d3bqg4rq0zgw9rgb271kb12z32ffgz-doitlive-3.0.3...
wrapping `/nix/store/a5d3bqg4rq0zgw9rgb271kb12z32ffgz-doitlive-3.0.3/bin/doitlive'...
/nix/store/a5d3bqg4rq0zgw9rgb271kb12z32ffgz-doitlive-3.0.3
```
