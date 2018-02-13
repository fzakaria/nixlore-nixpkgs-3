From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] libyaml-cpp: 0.5.3 -> 0.6.1
Date: Tue, 13 Feb 2018 14:56:53 +0000
Message-ID: <34426.c365291142@nixpkgs.nixlore.dev>
In-Reply-To: <34426@nixpkgs.nixlore.dev>
References: <34426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34426#issuecomment-365291142
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.34426&attempt_id=4751ff93-d933-4ee9-9a91-2eb0af5862e2)

Partial log (click to expand)
```
shrinking /nix/store/jcbkcmycxzkv5l3xi4x375vbgibdlry8-powerdns-4.0.5/lib/pdns/libremotebackend.so
shrinking /nix/store/jcbkcmycxzkv5l3xi4x375vbgibdlry8-powerdns-4.0.5/lib/pdns/librandombackend.so
shrinking /nix/store/jcbkcmycxzkv5l3xi4x375vbgibdlry8-powerdns-4.0.5/lib/pdns/libgsqlite3backend.so
gzipping man pages under /nix/store/jcbkcmycxzkv5l3xi4x375vbgibdlry8-powerdns-4.0.5/share/man/
strip is /nix/store/5qj61lcvzlap87rf6blvf8p577d482bv-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/jcbkcmycxzkv5l3xi4x375vbgibdlry8-powerdns-4.0.5/lib  /nix/store/jcbkcmycxzkv5l3xi4x375vbgibdlry8-powerdns-4.0.5/bin  /nix/store/jcbkcmycxzkv5l3xi4x375vbgibdlry8-powerdns-4.0.5/sbin 
patching script interpreter paths in /nix/store/jcbkcmycxzkv5l3xi4x375vbgibdlry8-powerdns-4.0.5
checking for references to /tmp/nix-build-powerdns-4.0.5.drv-0 in /nix/store/jcbkcmycxzkv5l3xi4x375vbgibdlry8-powerdns-4.0.5...
moving /nix/store/jcbkcmycxzkv5l3xi4x375vbgibdlry8-powerdns-4.0.5/sbin/* to /nix/store/jcbkcmycxzkv5l3xi4x375vbgibdlry8-powerdns-4.0.5/bin
/nix/store/jcbkcmycxzkv5l3xi4x375vbgibdlry8-powerdns-4.0.5
```
