From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Squid fix CVE-2018-1000024 & CVE-2018-1000027
Date: Sun, 04 Feb 2018 09:13:21 +0000
Message-ID: <34581.c362892380@nixpkgs.nixlore.dev>
In-Reply-To: <34581@nixpkgs.nixlore.dev>
References: <34581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34581#issuecomment-362892380
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.gsc.io/?key=nixos/nixpkgs.34581&attempt_id=none)

Partial log (click to expand)
```
strip is /nix/store/5qj61lcvzlap87rf6blvf8p577d482bv-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/v7hh4cj6g3c1l7l22vvdsmj0ch78hxm8-squid-3.5.27/libexec  /nix/store/v7hh4cj6g3c1l7l22vvdsmj0ch78hxm8-squid-3.5.27/bin  /nix/store/v7hh4cj6g3c1l7l22vvdsmj0ch78hxm8-squid-3.5.27/sbin 
patching script interpreter paths in /nix/store/v7hh4cj6g3c1l7l22vvdsmj0ch78hxm8-squid-3.5.27
/nix/store/v7hh4cj6g3c1l7l22vvdsmj0ch78hxm8-squid-3.5.27/libexec/helper-mux.pl: interpreter directive changed from "/usr/bin/perl" to "/nix/store/yxqymnn0m0a4wzx49qxsq6782pw5rppd-perl-5.24.3/bin/perl"
/nix/store/v7hh4cj6g3c1l7l22vvdsmj0ch78hxm8-squid-3.5.27/libexec/basic_smb_auth.sh: interpreter directive changed from "/bin/sh" to "/nix/store/yq03c2ny43mc24j7dq5riznzb09ddhpq-bash-4.4-p12/bin/sh"
/nix/store/v7hh4cj6g3c1l7l22vvdsmj0ch78hxm8-squid-3.5.27/libexec/cert_valid.pl: interpreter directive changed from "/usr/bin/perl -w" to "/nix/store/yxqymnn0m0a4wzx49qxsq6782pw5rppd-perl-5.24.3/bin/perl -w"
/nix/store/v7hh4cj6g3c1l7l22vvdsmj0ch78hxm8-squid-3.5.27/libexec/url_fake_rewrite.sh: interpreter directive changed from "/bin/sh" to "/nix/store/yq03c2ny43mc24j7dq5riznzb09ddhpq-bash-4.4-p12/bin/sh"
checking for references to /tmp/nix-build-squid-3.5.27.drv-0 in /nix/store/v7hh4cj6g3c1l7l22vvdsmj0ch78hxm8-squid-3.5.27...
moving /nix/store/v7hh4cj6g3c1l7l22vvdsmj0ch78hxm8-squid-3.5.27/sbin/* to /nix/store/v7hh4cj6g3c1l7l22vvdsmj0ch78hxm8-squid-3.5.27/bin
error: build of ‘/nix/store/y4ysggr9cvb58j0jnaf65ws4f21fjd5z-squid-4.0.23.drv’ failed
```
