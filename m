From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] invoice2data: init at 0.2.93
Date: Wed, 30 May 2018 15:13:04 +0000
Message-ID: <41256.c393200734@nixpkgs.nixlore.dev>
In-Reply-To: <41256@nixpkgs.nixlore.dev>
References: <41256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41256#issuecomment-393200734
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41256&attempt_id=25eee0a0-fdd4-410f-9439-807fd2f429e1)

Attempted: invoice2data

Partial log (click to expand)
```
  Consider adding this directory to PATH or, if you prefer to suppress this warning, use --no-warn-script-location.
Successfully installed invoice2data-0.2.93
/build/invoice2data-0.2.93
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/1y2v1zimqj3k8gc92brp9izmah9841vw-python3.6-invoice2data-0.2.93
strip is /nix/store/92d2ifxcni4n3zx9s8wnkcjlvnx5ajlc-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/1y2v1zimqj3k8gc92brp9izmah9841vw-python3.6-invoice2data-0.2.93/lib  /nix/store/1y2v1zimqj3k8gc92brp9izmah9841vw-python3.6-invoice2data-0.2.93/bin
patching script interpreter paths in /nix/store/1y2v1zimqj3k8gc92brp9izmah9841vw-python3.6-invoice2data-0.2.93
checking for references to /build in /nix/store/1y2v1zimqj3k8gc92brp9izmah9841vw-python3.6-invoice2data-0.2.93...
wrapping `/nix/store/1y2v1zimqj3k8gc92brp9izmah9841vw-python3.6-invoice2data-0.2.93/bin/invoice2data'...
```
