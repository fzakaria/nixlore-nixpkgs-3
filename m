From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gqrx: 2.11.1 -> 2.11.2
Date: Sat, 31 Mar 2018 16:40:16 +0000
Message-ID: <38236.c377705986@nixpkgs.nixlore.dev>
In-Reply-To: <38236@nixpkgs.nixlore.dev>
References: <38236@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38236#issuecomment-377705986
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38236&attempt_id=d56e82b0-ef44-498a-b6f2-f115496b55da)

Attempted: gqrx

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/h03z2vlzf1m2a30dqajpig2mj6gyq5dl-gqrx-2.11.2
shrinking /nix/store/h03z2vlzf1m2a30dqajpig2mj6gyq5dl-gqrx-2.11.2/bin/gqrx
strip is /nix/store/fzcs0fn6bb04m82frhlb78nc03ny3w55-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/h03z2vlzf1m2a30dqajpig2mj6gyq5dl-gqrx-2.11.2/bin
patching script interpreter paths in /nix/store/h03z2vlzf1m2a30dqajpig2mj6gyq5dl-gqrx-2.11.2
checking for references to /tmp/nix-build-gqrx-2.11.2.drv-0 in /nix/store/h03z2vlzf1m2a30dqajpig2mj6gyq5dl-gqrx-2.11.2...
postPatchMkspecs
postPatchMkspecs
/nix/store/h03z2vlzf1m2a30dqajpig2mj6gyq5dl-gqrx-2.11.2
```
