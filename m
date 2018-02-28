From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sslmate: 1.5.0 -> 1.6.0
Date: Wed, 28 Feb 2018 04:21:55 +0000
Message-ID: <36034.c369117061@nixpkgs.nixlore.dev>
In-Reply-To: <36034@nixpkgs.nixlore.dev>
References: <36034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36034#issuecomment-369117061
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36034&attempt_id=c7d789b8-3b8b-468c-97a6-8416a39697d0)

Partial log (click to expand)
```
gzipping man pages under /nix/store/ggkar7qwxpljkn4jy171cj8kfghlqkr7-sslmate-1.6.0/share/man/
strip is /nix/store/4sdh09gmvl15cy0zb6i7mbvxh5syz206-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/ggkar7qwxpljkn4jy171cj8kfghlqkr7-sslmate-1.6.0/libexec  /nix/store/ggkar7qwxpljkn4jy171cj8kfghlqkr7-sslmate-1.6.0/bin
patching script interpreter paths in /nix/store/ggkar7qwxpljkn4jy171cj8kfghlqkr7-sslmate-1.6.0
/nix/store/ggkar7qwxpljkn4jy171cj8kfghlqkr7-sslmate-1.6.0/bin/.sslmate-wrapped: interpreter directive changed from "/usr/bin/env perl" to "/nix/store/zdy8xlih8znc7kkgdwhsih504hy8c8w0-perl-5.24.3/bin/perl"
/nix/store/ggkar7qwxpljkn4jy171cj8kfghlqkr7-sslmate-1.6.0/libexec/sslmate/approval/dns/cloudflare: interpreter directive changed from "/usr/bin/env perl" to "/nix/store/zdy8xlih8znc7kkgdwhsih504hy8c8w0-perl-5.24.3/bin/perl"
/nix/store/ggkar7qwxpljkn4jy171cj8kfghlqkr7-sslmate-1.6.0/libexec/sslmate/approval/dns/digitalocean: interpreter directive changed from "/usr/bin/env perl" to "/nix/store/zdy8xlih8znc7kkgdwhsih504hy8c8w0-perl-5.24.3/bin/perl"
/nix/store/ggkar7qwxpljkn4jy171cj8kfghlqkr7-sslmate-1.6.0/libexec/sslmate/approval/dns/dnsimple: interpreter directive changed from "/usr/bin/env perl" to "/nix/store/zdy8xlih8znc7kkgdwhsih504hy8c8w0-perl-5.24.3/bin/perl"
/nix/store/ggkar7qwxpljkn4jy171cj8kfghlqkr7-sslmate-1.6.0/libexec/sslmate/approval/http/documentroot: interpreter directive changed from "/bin/sh -e" to "/nix/store/pkjmwq7sqrvjg7cjiph6hq0khsmfl6p8-bash-4.4-p12/bin/sh -e"
/nix/store/ggkar7qwxpljkn4jy171cj8kfghlqkr7-sslmate-1.6.0
```
