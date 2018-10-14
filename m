From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sslmate: 1.6.0 -> 1.7.0
Date: Sun, 14 Oct 2018 02:17:08 +0000
Message-ID: <48364.c429590538@nixpkgs.nixlore.dev>
In-Reply-To: <48364@nixpkgs.nixlore.dev>
References: <48364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48364#issuecomment-429590538
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48364&attempt_id=2625cb9c-29db-4e37-ba25-b25db7f35123)

Attempted: sslmate

Partial log (click to expand)
```
gzipping man pages under /nix/store/2r0ka9yxk4wzw2jv4wnr5zqz6vd3xrdh-sslmate-1.7.0/share/man/
strip is /nix/store/53nysl8bqwxihwzs1pgwka20nf8mbvlp-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/2r0ka9yxk4wzw2jv4wnr5zqz6vd3xrdh-sslmate-1.7.0/libexec  /nix/store/2r0ka9yxk4wzw2jv4wnr5zqz6vd3xrdh-sslmate-1.7.0/bin
patching script interpreter paths in /nix/store/2r0ka9yxk4wzw2jv4wnr5zqz6vd3xrdh-sslmate-1.7.0
/nix/store/2r0ka9yxk4wzw2jv4wnr5zqz6vd3xrdh-sslmate-1.7.0/bin/.sslmate-wrapped: interpreter directive changed from "/usr/bin/env perl" to "/nix/store/b77j94860vkabqczd41q1k1bw6z6njdb-perl-5.28.0/bin/perl"
/nix/store/2r0ka9yxk4wzw2jv4wnr5zqz6vd3xrdh-sslmate-1.7.0/libexec/sslmate/approval/dns/cloudflare: interpreter directive changed from "/usr/bin/env perl" to "/nix/store/b77j94860vkabqczd41q1k1bw6z6njdb-perl-5.28.0/bin/perl"
/nix/store/2r0ka9yxk4wzw2jv4wnr5zqz6vd3xrdh-sslmate-1.7.0/libexec/sslmate/approval/dns/digitalocean: interpreter directive changed from "/usr/bin/env perl" to "/nix/store/b77j94860vkabqczd41q1k1bw6z6njdb-perl-5.28.0/bin/perl"
/nix/store/2r0ka9yxk4wzw2jv4wnr5zqz6vd3xrdh-sslmate-1.7.0/libexec/sslmate/approval/dns/dnsimple: interpreter directive changed from "/usr/bin/env perl" to "/nix/store/b77j94860vkabqczd41q1k1bw6z6njdb-perl-5.28.0/bin/perl"
/nix/store/2r0ka9yxk4wzw2jv4wnr5zqz6vd3xrdh-sslmate-1.7.0/libexec/sslmate/approval/http/documentroot: interpreter directive changed from "/bin/sh -e" to "/nix/store/frkmk9zf3vdkdbh05hlhln8j17srj8fx-bash-4.4-p23/bin/sh -e"
/nix/store/2r0ka9yxk4wzw2jv4wnr5zqz6vd3xrdh-sslmate-1.7.0
```
