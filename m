From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hiawatha: 10.7 -> 10.8.1
Date: Mon, 07 May 2018 10:28:49 +0000
Message-ID: <40101.c387024700@nixpkgs.nixlore.dev>
In-Reply-To: <40101@nixpkgs.nixlore.dev>
References: <40101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40101#issuecomment-387024700
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40101&attempt_id=b115cc35-5467-495c-8e41-cb4e78973cca)

Attempted: hiawatha

Partial log (click to expand)
```
shrinking /nix/store/srbakpwirz3sq64djq5kliq3a7xbwha0-hiawatha-10.8.1/lib/hiawatha/libmbedx509.so.2.8.0
shrinking /nix/store/srbakpwirz3sq64djq5kliq3a7xbwha0-hiawatha-10.8.1/lib/hiawatha/libmbedtls.so.2.8.0
shrinking /nix/store/srbakpwirz3sq64djq5kliq3a7xbwha0-hiawatha-10.8.1/bin/ssi-cgi
gzipping man pages under /nix/store/srbakpwirz3sq64djq5kliq3a7xbwha0-hiawatha-10.8.1/share/man/
strip is /nix/store/gp7fylxwn18b7pl2c18ks89hsiaxyfvf-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/srbakpwirz3sq64djq5kliq3a7xbwha0-hiawatha-10.8.1/lib  /nix/store/srbakpwirz3sq64djq5kliq3a7xbwha0-hiawatha-10.8.1/bin  /nix/store/srbakpwirz3sq64djq5kliq3a7xbwha0-hiawatha-10.8.1/sbin
patching script interpreter paths in /nix/store/srbakpwirz3sq64djq5kliq3a7xbwha0-hiawatha-10.8.1
checking for references to /build in /nix/store/srbakpwirz3sq64djq5kliq3a7xbwha0-hiawatha-10.8.1...
moving /nix/store/srbakpwirz3sq64djq5kliq3a7xbwha0-hiawatha-10.8.1/sbin/* to /nix/store/srbakpwirz3sq64djq5kliq3a7xbwha0-hiawatha-10.8.1/bin
/nix/store/srbakpwirz3sq64djq5kliq3a7xbwha0-hiawatha-10.8.1
```
