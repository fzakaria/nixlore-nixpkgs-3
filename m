From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] vagrant: 2.1.2 -> 2.2.0 + vagrant-libvirt: init at 2.2.0
Date: Wed, 07 Nov 2018 08:37:27 +0000
Message-ID: <49220.c436546124@nixpkgs.nixlore.dev>
In-Reply-To: <49220@nixpkgs.nixlore.dev>
References: <49220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49220#issuecomment-436546124
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49220&attempt_id=f5ceaba8-0bd6-42c0-996d-690502b9af3c)

Attempted: vagrant

Partial log (click to expand)
```
shrinking /nix/store/h5bg6ci03x9mqpxx27p12x31bnmpy2lm-dnsmasq-2.79/bin/dhcp_release6
shrinking /nix/store/h5bg6ci03x9mqpxx27p12x31bnmpy2lm-dnsmasq-2.79/bin/dhcp_release
shrinking /nix/store/h5bg6ci03x9mqpxx27p12x31bnmpy2lm-dnsmasq-2.79/bin/dhcp_lease_time
shrinking /nix/store/h5bg6ci03x9mqpxx27p12x31bnmpy2lm-dnsmasq-2.79/bin/dnsmasq
gzipping man pages under /nix/store/h5bg6ci03x9mqpxx27p12x31bnmpy2lm-dnsmasq-2.79/share/man/
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/h5bg6ci03x9mqpxx27p12x31bnmpy2lm-dnsmasq-2.79/bin
patching script interpreter paths in /nix/store/h5bg6ci03x9mqpxx27p12x31bnmpy2lm-dnsmasq-2.79
checking for references to /build in /nix/store/h5bg6ci03x9mqpxx27p12x31bnmpy2lm-dnsmasq-2.79...
/nix/store/j4dmdr2rx9hz9y5xvg0dc5r0n15qj8r5-vagrant-2.2.0
```
