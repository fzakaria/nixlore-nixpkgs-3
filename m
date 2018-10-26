From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] whois: 5.3.2 -> 5.4.0
Date: Fri, 26 Oct 2018 18:49:28 +0000
Message-ID: <49176.c433508016@nixpkgs.nixlore.dev>
In-Reply-To: <49176@nixpkgs.nixlore.dev>
References: <49176@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49176#issuecomment-433508016
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49176&attempt_id=af737c0c-7491-4b1f-8aae-a09367299d00)

Attempted: whois

Partial log (click to expand)
```
install -m 0644 whois.conf.5 /nix/store/w37gyvq8qkzib6mb49fqd4msaz9whhzs-whois-5.4.0/share/man/man5/
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/w37gyvq8qkzib6mb49fqd4msaz9whhzs-whois-5.4.0
shrinking /nix/store/w37gyvq8qkzib6mb49fqd4msaz9whhzs-whois-5.4.0/bin/whois
gzipping man pages under /nix/store/w37gyvq8qkzib6mb49fqd4msaz9whhzs-whois-5.4.0/share/man/
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/w37gyvq8qkzib6mb49fqd4msaz9whhzs-whois-5.4.0/bin
patching script interpreter paths in /nix/store/w37gyvq8qkzib6mb49fqd4msaz9whhzs-whois-5.4.0
checking for references to /build in /nix/store/w37gyvq8qkzib6mb49fqd4msaz9whhzs-whois-5.4.0...
/nix/store/w37gyvq8qkzib6mb49fqd4msaz9whhzs-whois-5.4.0
```
