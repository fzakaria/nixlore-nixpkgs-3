From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] firefoxPackages.tor-browser: 7.5.6 -> 8.0.2
Date: Sun, 21 Oct 2018 20:15:27 +0000
Message-ID: <48715.c431700307@nixpkgs.nixlore.dev>
In-Reply-To: <48715@nixpkgs.nixlore.dev>
References: <48715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48715#issuecomment-431700307
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48715&attempt_id=a9b4b715-a223-4872-808a-94c0be1c6124)

Attempted: firefoxPackages.tor-browser, firefoxPackages.tor-browser-8-0

Partial log (click to expand)
```
shrinking /nix/store/5qis3i8fkhhm0bnkd22mgy8phghm3v06-tor-browser-unwrapped-8.0.2/lib/firefox/libsoftokn3.so
shrinking /nix/store/5qis3i8fkhhm0bnkd22mgy8phghm3v06-tor-browser-unwrapped-8.0.2/lib/firefox/pingsender
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/5qis3i8fkhhm0bnkd22mgy8phghm3v06-tor-browser-unwrapped-8.0.2/lib  /nix/store/5qis3i8fkhhm0bnkd22mgy8phghm3v06-tor-browser-unwrapped-8.0.2/bin
patching script interpreter paths in /nix/store/5qis3i8fkhhm0bnkd22mgy8phghm3v06-tor-browser-unwrapped-8.0.2
checking for references to /build in /nix/store/5qis3i8fkhhm0bnkd22mgy8phghm3v06-tor-browser-unwrapped-8.0.2...
running install tests
Mozilla Firefox 60.2.1
/nix/store/5qis3i8fkhhm0bnkd22mgy8phghm3v06-tor-browser-unwrapped-8.0.2
/nix/store/5qis3i8fkhhm0bnkd22mgy8phghm3v06-tor-browser-unwrapped-8.0.2
```
