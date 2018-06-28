From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] feh: 2.26.3 -> 2.26.4
Date: Thu, 28 Jun 2018 04:57:21 +0000
Message-ID: <42705.c400910788@nixpkgs.nixlore.dev>
In-Reply-To: <42705@nixpkgs.nixlore.dev>
References: <42705@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42705#issuecomment-400910788
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42705&attempt_id=db4ce86d-83e3-4dce-9bd5-72188c2b834b)

Attempted: feh

Partial log (click to expand)
```
rmdir: failed to remove '/nix/store/lyl262264skw46rc4k144wqr0y6wml1q-feh-2.26.4/share': Directory not empty
strip is /nix/store/7ddbq63v97nk8gkbf7gcsfmby37h6gbl-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/lyl262264skw46rc4k144wqr0y6wml1q-feh-2.26.4/bin
patching script interpreter paths in /nix/store/lyl262264skw46rc4k144wqr0y6wml1q-feh-2.26.4
gzipping man pages under /nix/store/06hmark9inwj5acz19069z47p7igzq1r-feh-2.26.4-man/share/man/
strip is /nix/store/7ddbq63v97nk8gkbf7gcsfmby37h6gbl-cctools-binutils-darwin/bin/strip
patching script interpreter paths in /nix/store/06hmark9inwj5acz19069z47p7igzq1r-feh-2.26.4-man
strip is /nix/store/7ddbq63v97nk8gkbf7gcsfmby37h6gbl-cctools-binutils-darwin/bin/strip
patching script interpreter paths in /nix/store/7ix5ads21w5lbbj7rd7vgzw3x8pbrgp3-feh-2.26.4-doc
/nix/store/lyl262264skw46rc4k144wqr0y6wml1q-feh-2.26.4
```
