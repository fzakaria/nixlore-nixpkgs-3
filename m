From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rosegarden: 17.12.1 -> 18.06
Date: Thu, 06 Sep 2018 19:37:28 +0000
Message-ID: <46188.c419216042@nixpkgs.nixlore.dev>
In-Reply-To: <46188@nixpkgs.nixlore.dev>
References: <46188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46188#issuecomment-419216042
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46188&attempt_id=6eba2a07-98ee-4270-a08b-bf09895349a9)

Attempted: rosegarden

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/73kk8fxnx4ihc79w1id2vj0d3bm2nfcg-rosegarden-18.06
shrinking /nix/store/73kk8fxnx4ihc79w1id2vj0d3bm2nfcg-rosegarden-18.06/bin/rosegarden
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/73kk8fxnx4ihc79w1id2vj0d3bm2nfcg-rosegarden-18.06/bin
patching script interpreter paths in /nix/store/73kk8fxnx4ihc79w1id2vj0d3bm2nfcg-rosegarden-18.06
checking for references to /build in /nix/store/73kk8fxnx4ihc79w1id2vj0d3bm2nfcg-rosegarden-18.06...
postPatchMkspecs
postPatchMkspecs
/nix/store/73kk8fxnx4ihc79w1id2vj0d3bm2nfcg-rosegarden-18.06
```
