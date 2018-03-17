From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] chuck: fix darwin build
Date: Sat, 17 Mar 2018 17:18:38 +0000
Message-ID: <37246.c373937093@nixpkgs.nixlore.dev>
In-Reply-To: <37246@nixpkgs.nixlore.dev>
References: <37246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37246#issuecomment-373937093
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37246&attempt_id=83ba3ece-d408-4e12-8e25-bdea7fe725cb)

Attempted: chuck

Partial log (click to expand)
```
make: Leaving directory '/build/chuck-1.3.5.2/src'
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/bzqp2h45iwxvq4gi3kr0nigd0ndgd0i1-chuck-1.3.5.2
shrinking /nix/store/bzqp2h45iwxvq4gi3kr0nigd0ndgd0i1-chuck-1.3.5.2/bin/chuck
strip is /nix/store/fzcs0fn6bb04m82frhlb78nc03ny3w55-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/bzqp2h45iwxvq4gi3kr0nigd0ndgd0i1-chuck-1.3.5.2/bin
patching script interpreter paths in /nix/store/bzqp2h45iwxvq4gi3kr0nigd0ndgd0i1-chuck-1.3.5.2
checking for references to /build in /nix/store/bzqp2h45iwxvq4gi3kr0nigd0ndgd0i1-chuck-1.3.5.2...
/nix/store/bzqp2h45iwxvq4gi3kr0nigd0ndgd0i1-chuck-1.3.5.2
```
