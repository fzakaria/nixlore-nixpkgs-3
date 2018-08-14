From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ratpoints: 2.1.3 -> 2.1.3.p4; add darwin support
Date: Tue, 14 Aug 2018 04:49:03 +0000
Message-ID: <45009.c412753694@nixpkgs.nixlore.dev>
In-Reply-To: <45009@nixpkgs.nixlore.dev>
References: <45009@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45009#issuecomment-412753694
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45009&attempt_id=be3695a8-4a70-4abe-a9a0-22166a63d2f4)

Attempted: ratpoints

Partial log (click to expand)
```
chmod 755 /nix/store/2bknz6bf778rgf7gx01sng5r3v3ki0rr-ratpoints-2.1.3.p4/bin/ratpoints
cp ratpoints.h /nix/store/2bknz6bf778rgf7gx01sng5r3v3ki0rr-ratpoints-2.1.3.p4/include/
chmod 644 /nix/store/2bknz6bf778rgf7gx01sng5r3v3ki0rr-ratpoints-2.1.3.p4/include/ratpoints.h
cp libratpoints.a /nix/store/2bknz6bf778rgf7gx01sng5r3v3ki0rr-ratpoints-2.1.3.p4/lib/
chmod 644 /nix/store/2bknz6bf778rgf7gx01sng5r3v3ki0rr-ratpoints-2.1.3.p4/lib/libratpoints.a
post-installation fixup
strip is /nix/store/251fvx4mx9q4zarbca5cciasmn66p668-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/2bknz6bf778rgf7gx01sng5r3v3ki0rr-ratpoints-2.1.3.p4/lib  /nix/store/2bknz6bf778rgf7gx01sng5r3v3ki0rr-ratpoints-2.1.3.p4/bin
patching script interpreter paths in /nix/store/2bknz6bf778rgf7gx01sng5r3v3ki0rr-ratpoints-2.1.3.p4
/nix/store/2bknz6bf778rgf7gx01sng5r3v3ki0rr-ratpoints-2.1.3.p4
```
