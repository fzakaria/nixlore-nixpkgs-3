From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xorg.libxshmfence: 1.2 -> 1.3
Date: Tue, 20 Mar 2018 21:09:17 +0000
Message-ID: <37489.c374757514@nixpkgs.nixlore.dev>
In-Reply-To: <37489@nixpkgs.nixlore.dev>
References: <37489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37489#issuecomment-374757514
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37489&attempt_id=702a6186-f9c9-4d42-b942-8cadfbd242e6)

Attempted: xorg.libxshmfence

Partial log (click to expand)
```
strip is /nix/store/fzcs0fn6bb04m82frhlb78nc03ny3w55-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/jxzvvyjjqv0q8yds3cdlf7pcxx6gah0a-libxshmfence-1.3/lib
patching script interpreter paths in /nix/store/jxzvvyjjqv0q8yds3cdlf7pcxx6gah0a-libxshmfence-1.3
checking for references to /build in /nix/store/jxzvvyjjqv0q8yds3cdlf7pcxx6gah0a-libxshmfence-1.3...
shrinking RPATHs of ELF executables and libraries in /nix/store/d728gn1n2gkii98rd9fq2x15f490mx9s-libxshmfence-1.3-dev
strip is /nix/store/fzcs0fn6bb04m82frhlb78nc03ny3w55-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/d728gn1n2gkii98rd9fq2x15f490mx9s-libxshmfence-1.3-dev/lib
patching script interpreter paths in /nix/store/d728gn1n2gkii98rd9fq2x15f490mx9s-libxshmfence-1.3-dev
checking for references to /build in /nix/store/d728gn1n2gkii98rd9fq2x15f490mx9s-libxshmfence-1.3-dev...
/nix/store/jxzvvyjjqv0q8yds3cdlf7pcxx6gah0a-libxshmfence-1.3
```
