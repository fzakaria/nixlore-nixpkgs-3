From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cryptsetup: 2.0.3 -> 2.0.4
Date: Thu, 23 Aug 2018 17:26:53 +0000
Message-ID: <45385.c415501795@nixpkgs.nixlore.dev>
In-Reply-To: <45385@nixpkgs.nixlore.dev>
References: <45385@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45385#issuecomment-415501795
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45385&attempt_id=688abdda-11fc-4a00-a03c-88c5a72d88c9)

Attempted: cryptsetup

Partial log (click to expand)
```
/nix/store/8wl4dykwswy42wxj671b6k7vk2ydxg86-binutils-2.30/bin/strip is /nix/store/8wl4dykwswy42wxj671b6k7vk2ydxg86-binutils-2.30/bin/strip
stripping (with command /nix/store/8wl4dykwswy42wxj671b6k7vk2ydxg86-binutils-2.30/bin/strip and flags -S) in /nix/store/d3f3z0zba88f6s8mz8cspnlgljgd6gwd-cryptsetup-2.0.4-dev/lib
patching script interpreter paths in /nix/store/d3f3z0zba88f6s8mz8cspnlgljgd6gwd-cryptsetup-2.0.4-dev
checking for references to /build in /nix/store/d3f3z0zba88f6s8mz8cspnlgljgd6gwd-cryptsetup-2.0.4-dev...
shrinking RPATHs of ELF executables and libraries in /nix/store/wimd4lki5g8pi8h4iq53apbmkqj2x0zd-cryptsetup-2.0.4-man
gzipping man pages under /nix/store/wimd4lki5g8pi8h4iq53apbmkqj2x0zd-cryptsetup-2.0.4-man/share/man/
/nix/store/8wl4dykwswy42wxj671b6k7vk2ydxg86-binutils-2.30/bin/strip is /nix/store/8wl4dykwswy42wxj671b6k7vk2ydxg86-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/wimd4lki5g8pi8h4iq53apbmkqj2x0zd-cryptsetup-2.0.4-man
checking for references to /build in /nix/store/wimd4lki5g8pi8h4iq53apbmkqj2x0zd-cryptsetup-2.0.4-man...
/nix/store/skajrwn2r0xkskmk4wg0b14yk5ap1k9w-cryptsetup-2.0.4
```
