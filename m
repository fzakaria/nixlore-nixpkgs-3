From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pidgin-sipe: 1.23.0 -> 1.23.2
Date: Sat, 17 Mar 2018 10:35:39 +0000
Message-ID: <37240.c373910342@nixpkgs.nixlore.dev>
In-Reply-To: <37240@nixpkgs.nixlore.dev>
References: <37240@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37240#issuecomment-373910342
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37240&attempt_id=9113dedd-2a68-4e72-8bd3-d7d285df6a83)

Attempted: pidgin-sipe

Partial log (click to expand)
```
 58066874   2236 -rwxr-xr-x   1  nixbld   nixbld    2289360 Mar 17 10:35 /nix/store/wc3h6fwyphfi2ldxi3i090n0n6rq4z28-pidgin-sipe-1.23.2/lib/purple-2/libsipe.so
 58066875      4 -rwxr-xr-x   1  nixbld   nixbld       3828 Mar 17 10:35 /nix/store/wc3h6fwyphfi2ldxi3i090n0n6rq4z28-pidgin-sipe-1.23.2/lib/purple-2/libsipe.la
glibPreFixupPhase
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/wc3h6fwyphfi2ldxi3i090n0n6rq4z28-pidgin-sipe-1.23.2
shrinking /nix/store/wc3h6fwyphfi2ldxi3i090n0n6rq4z28-pidgin-sipe-1.23.2/lib/purple-2/libsipe.so
strip is /nix/store/fzcs0fn6bb04m82frhlb78nc03ny3w55-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/wc3h6fwyphfi2ldxi3i090n0n6rq4z28-pidgin-sipe-1.23.2/lib 
patching script interpreter paths in /nix/store/wc3h6fwyphfi2ldxi3i090n0n6rq4z28-pidgin-sipe-1.23.2
checking for references to /tmp/nix-build-pidgin-sipe-1.23.2.drv-0 in /nix/store/wc3h6fwyphfi2ldxi3i090n0n6rq4z28-pidgin-sipe-1.23.2...
```
