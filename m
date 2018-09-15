From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] doitlive: 3.0.3 -> 4.0.1
Date: Sat, 15 Sep 2018 21:18:36 +0000
Message-ID: <46668.c421636403@nixpkgs.nixlore.dev>
In-Reply-To: <46668@nixpkgs.nixlore.dev>
References: <46668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46668#issuecomment-421636403
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46668&attempt_id=7380aa74-f89a-4c5f-82fc-cdeb577afc32)

Attempted: doitlive, python27Packages.click-completion, python27Packages.click-didyoumean, python27Packages.shellingham, python36Packages.click-completion, python36Packages.click-didyoumean, python36Packages.shellingham

Partial log (click to expand)
```
Successfully installed doitlive-4.0.1
/build/doitlive-4.0.1
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/hwd9abghlvnln6gr5r1jp8pqnfcqs1gd-doitlive-4.0.1
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/hwd9abghlvnln6gr5r1jp8pqnfcqs1gd-doitlive-4.0.1/lib  /nix/store/hwd9abghlvnln6gr5r1jp8pqnfcqs1gd-doitlive-4.0.1/bin
patching script interpreter paths in /nix/store/hwd9abghlvnln6gr5r1jp8pqnfcqs1gd-doitlive-4.0.1
checking for references to /build in /nix/store/hwd9abghlvnln6gr5r1jp8pqnfcqs1gd-doitlive-4.0.1...
wrapping `/nix/store/hwd9abghlvnln6gr5r1jp8pqnfcqs1gd-doitlive-4.0.1/bin/doitlive'...
error: build of '/nix/store/7kjmf35mhyfnzhhy9ixmx1p3zygm9kzr-python2.7-click-completion-0.4.1.drv' failed
```
