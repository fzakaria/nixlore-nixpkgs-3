From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sslmate: 1.5.0 -> 1.6.0
Date: Wed, 28 Feb 2018 04:25:17 +0000
Message-ID: <36034.c369117545@nixpkgs.nixlore.dev>
In-Reply-To: <36034@nixpkgs.nixlore.dev>
References: <36034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36034#issuecomment-369117545
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36034&attempt_id=e7812b53-fb54-440c-ac31-5dc396b84ec3)

Partial log (click to expand)
```
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/cifmnprcfrgiz551lg7n5js4fblmhrr4-sslmate-1.6.0/libexec  /nix/store/cifmnprcfrgiz551lg7n5js4fblmhrr4-sslmate-1.6.0/bin 
patching script interpreter paths in /nix/store/cifmnprcfrgiz551lg7n5js4fblmhrr4-sslmate-1.6.0
/nix/store/cifmnprcfrgiz551lg7n5js4fblmhrr4-sslmate-1.6.0/bin/.sslmate-wrapped: interpreter directive changed from "/usr/bin/env perl" to "/nix/store/s029gmjpgvm776wfb56naqny9qja9339-perl-5.24.3/bin/perl"
/nix/store/cifmnprcfrgiz551lg7n5js4fblmhrr4-sslmate-1.6.0/libexec/sslmate/approval/http/documentroot: interpreter directive changed from "/bin/sh -e" to "/nix/store/zqh3l3lyw32q1ayb15bnvg9f24j5v2p0-bash-4.4-p12/bin/sh -e"
/nix/store/cifmnprcfrgiz551lg7n5js4fblmhrr4-sslmate-1.6.0/libexec/sslmate/approval/dns/dnsimple: interpreter directive changed from "/usr/bin/env perl" to "/nix/store/s029gmjpgvm776wfb56naqny9qja9339-perl-5.24.3/bin/perl"
/nix/store/cifmnprcfrgiz551lg7n5js4fblmhrr4-sslmate-1.6.0/libexec/sslmate/approval/dns/digitalocean: interpreter directive changed from "/usr/bin/env perl" to "/nix/store/s029gmjpgvm776wfb56naqny9qja9339-perl-5.24.3/bin/perl"
/nix/store/cifmnprcfrgiz551lg7n5js4fblmhrr4-sslmate-1.6.0/libexec/sslmate/approval/dns/cloudflare: interpreter directive changed from "/usr/bin/env perl" to "/nix/store/s029gmjpgvm776wfb56naqny9qja9339-perl-5.24.3/bin/perl"
checking for references to /tmp/nix-build-sslmate-1.6.0.drv-0 in /nix/store/cifmnprcfrgiz551lg7n5js4fblmhrr4-sslmate-1.6.0...
/nix/store/cifmnprcfrgiz551lg7n5js4fblmhrr4-sslmate-1.6.0
```
