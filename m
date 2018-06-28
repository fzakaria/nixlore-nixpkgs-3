From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] brotli: 1.0.4 -> 1.0.5
Date: Thu, 28 Jun 2018 03:04:15 +0000
Message-ID: <42701.c400896121@nixpkgs.nixlore.dev>
In-Reply-To: <42701@nixpkgs.nixlore.dev>
References: <42701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42701#issuecomment-400896121
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42701&attempt_id=77795baa-707e-415a-ac5b-686e901729a7)

Attempted: brotli

Partial log (click to expand)
```
strip is /nix/store/7ddbq63v97nk8gkbf7gcsfmby37h6gbl-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/8nf8j5f7imq5yr8blc0gmijaqgvfa6ag-brotli-1.0.5/bin
patching script interpreter paths in /nix/store/8nf8j5f7imq5yr8blc0gmijaqgvfa6ag-brotli-1.0.5
strip is /nix/store/7ddbq63v97nk8gkbf7gcsfmby37h6gbl-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/v3h23gn5kkxw4nnhj0z139214z8gzk80-brotli-1.0.5-dev/lib
patching script interpreter paths in /nix/store/v3h23gn5kkxw4nnhj0z139214z8gzk80-brotli-1.0.5-dev
strip is /nix/store/7ddbq63v97nk8gkbf7gcsfmby37h6gbl-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/kmlay5b2bf9bk09dfxsrqxnkm85jqim2-brotli-1.0.5-lib/lib
patching script interpreter paths in /nix/store/kmlay5b2bf9bk09dfxsrqxnkm85jqim2-brotli-1.0.5-lib
/nix/store/8nf8j5f7imq5yr8blc0gmijaqgvfa6ag-brotli-1.0.5
```
