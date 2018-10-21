From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] firefoxPackages.tor-browser: 7.5.6 -> 8.0.2
Date: Sun, 21 Oct 2018 19:31:59 +0000
Message-ID: <48715.c431697078@nixpkgs.nixlore.dev>
In-Reply-To: <48715@nixpkgs.nixlore.dev>
References: <48715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48715#issuecomment-431697078
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48715&attempt_id=3b621e83-24d6-4123-a5ef-038929e2de52)

Attempted: firefoxPackages.tor-browser

Partial log (click to expand)
```
shrinking /nix/store/sqnhnkcxgiv5qkgm95vygk9i47ikl0cb-tor-browser-unwrapped-7.5.6/lib/firefox-52.9.0/libssl3.so
shrinking /nix/store/sqnhnkcxgiv5qkgm95vygk9i47ikl0cb-tor-browser-unwrapped-7.5.6/lib/firefox-52.9.0/libsoftokn3.so
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/sqnhnkcxgiv5qkgm95vygk9i47ikl0cb-tor-browser-unwrapped-7.5.6/lib  /nix/store/sqnhnkcxgiv5qkgm95vygk9i47ikl0cb-tor-browser-unwrapped-7.5.6/bin
patching script interpreter paths in /nix/store/sqnhnkcxgiv5qkgm95vygk9i47ikl0cb-tor-browser-unwrapped-7.5.6
/nix/store/sqnhnkcxgiv5qkgm95vygk9i47ikl0cb-tor-browser-unwrapped-7.5.6/lib/firefox-52.9.0/run-mozilla.sh: interpreter directive changed from "/bin/sh" to "/nix/store/dsyc1z7ck08ga7l0b1jcxx35wj69qcii-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/sqnhnkcxgiv5qkgm95vygk9i47ikl0cb-tor-browser-unwrapped-7.5.6...
running install tests
Mozilla Firefox 52.9.0
/nix/store/sqnhnkcxgiv5qkgm95vygk9i47ikl0cb-tor-browser-unwrapped-7.5.6
```
