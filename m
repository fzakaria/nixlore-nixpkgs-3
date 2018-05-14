From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stubby: 0.2.2 -> 0.2.3
Date: Mon, 14 May 2018 02:48:20 +0000
Message-ID: <40465.c388682217@nixpkgs.nixlore.dev>
In-Reply-To: <40465@nixpkgs.nixlore.dev>
References: <40465@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40465#issuecomment-388682217
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40465&attempt_id=50b418dd-53f5-47b6-bd9f-3fc21d9846c2)

Attempted: stubby

Partial log (click to expand)
```
make[1]: Leaving directory '/build/source'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/y2zgai8j9dflfnlh7bqvhzhq7ziig1wc-stubby-0.2.3
shrinking /nix/store/y2zgai8j9dflfnlh7bqvhzhq7ziig1wc-stubby-0.2.3/bin/stubby
gzipping man pages under /nix/store/y2zgai8j9dflfnlh7bqvhzhq7ziig1wc-stubby-0.2.3/share/man/
strip is /nix/store/gp7fylxwn18b7pl2c18ks89hsiaxyfvf-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/y2zgai8j9dflfnlh7bqvhzhq7ziig1wc-stubby-0.2.3/bin
patching script interpreter paths in /nix/store/y2zgai8j9dflfnlh7bqvhzhq7ziig1wc-stubby-0.2.3
checking for references to /build in /nix/store/y2zgai8j9dflfnlh7bqvhzhq7ziig1wc-stubby-0.2.3...
/nix/store/y2zgai8j9dflfnlh7bqvhzhq7ziig1wc-stubby-0.2.3
```
