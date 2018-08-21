From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tootle: init 0.1.5
Date: Tue, 21 Aug 2018 16:16:42 +0000
Message-ID: <45431.c414732650@nixpkgs.nixlore.dev>
In-Reply-To: <45431@nixpkgs.nixlore.dev>
References: <45431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45431#issuecomment-414732650
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45431&attempt_id=0ad00b01-ee3b-48dc-9901-767278d512ba)

Attempted: tootle

Partial log (click to expand)
```
glibPreFixupPhase
post-installation fixup
Wrapping program /nix/store/9pg90k8jidcfq0yaj6q9bkqbqbmw9wwd-tootle-0.1.5/bin/com.github.bleakgrey.tootle
shrinking RPATHs of ELF executables and libraries in /nix/store/9pg90k8jidcfq0yaj6q9bkqbqbmw9wwd-tootle-0.1.5
shrinking /nix/store/9pg90k8jidcfq0yaj6q9bkqbqbmw9wwd-tootle-0.1.5/bin/.com.github.bleakgrey.tootle-wrapped
/nix/store/vp40my263xk32f07788srrgl59rycsna-binutils-2.30/bin/strip is /nix/store/vp40my263xk32f07788srrgl59rycsna-binutils-2.30/bin/strip
stripping (with command /nix/store/vp40my263xk32f07788srrgl59rycsna-binutils-2.30/bin/strip and flags -S) in /nix/store/9pg90k8jidcfq0yaj6q9bkqbqbmw9wwd-tootle-0.1.5/bin
patching script interpreter paths in /nix/store/9pg90k8jidcfq0yaj6q9bkqbqbmw9wwd-tootle-0.1.5
checking for references to /build in /nix/store/9pg90k8jidcfq0yaj6q9bkqbqbmw9wwd-tootle-0.1.5...
/nix/store/9pg90k8jidcfq0yaj6q9bkqbqbmw9wwd-tootle-0.1.5
```
