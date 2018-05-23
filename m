From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] whois: 5.3.0 -> 5.3.1
Date: Wed, 23 May 2018 01:22:28 +0000
Message-ID: <40948.c391190442@nixpkgs.nixlore.dev>
In-Reply-To: <40948@nixpkgs.nixlore.dev>
References: <40948@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40948#issuecomment-391190442
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40948&attempt_id=e4dacf44-b9e0-48b9-b72c-8ed76b9804c3)

Attempted: whois

Partial log (click to expand)
```
install -m 0644 whois.conf.5 /nix/store/a5y8lj75g0wzlr2jm72kqdbdi1fyanmb-whois-5.3.1/share/man/man5/
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/a5y8lj75g0wzlr2jm72kqdbdi1fyanmb-whois-5.3.1
shrinking /nix/store/a5y8lj75g0wzlr2jm72kqdbdi1fyanmb-whois-5.3.1/bin/whois
gzipping man pages under /nix/store/a5y8lj75g0wzlr2jm72kqdbdi1fyanmb-whois-5.3.1/share/man/
strip is /nix/store/jk6j4lh9v5mvjdbdc35sj0zffhhf6s56-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/a5y8lj75g0wzlr2jm72kqdbdi1fyanmb-whois-5.3.1/bin
patching script interpreter paths in /nix/store/a5y8lj75g0wzlr2jm72kqdbdi1fyanmb-whois-5.3.1
checking for references to /build in /nix/store/a5y8lj75g0wzlr2jm72kqdbdi1fyanmb-whois-5.3.1...
/nix/store/a5y8lj75g0wzlr2jm72kqdbdi1fyanmb-whois-5.3.1
```
