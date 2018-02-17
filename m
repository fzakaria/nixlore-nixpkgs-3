From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] softether: 4.20 -> 4.25
Date: Sat, 17 Feb 2018 11:05:25 +0000
Message-ID: <34997.c366433925@nixpkgs.nixlore.dev>
In-Reply-To: <34997@nixpkgs.nixlore.dev>
References: <34997@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34997#issuecomment-366433925
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.34997&attempt_id=b183bf6c-976b-49ba-834f-d931159888b6)

Partial log (click to expand)
```
shrinking /nix/store/k9sf0hl11sd5mv0yy4yf35yy7mq9if1m-softether-4.25/var/lib/softether/vpncmd/vpncmd
strip is /nix/store/adidfx4pa7vmvby0gjqqmiwg2x49yr27-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/k9sf0hl11sd5mv0yy4yf35yy7mq9if1m-softether-4.25/bin
patching script interpreter paths in /nix/store/k9sf0hl11sd5mv0yy4yf35yy7mq9if1m-softether-4.25
/nix/store/k9sf0hl11sd5mv0yy4yf35yy7mq9if1m-softether-4.25/bin/vpnserver: interpreter directive changed from "/bin/sh" to "/nix/store/fcxliihmhm2ak9z4890gk0qw63zsbrcx-bash-4.4-p12/bin/sh"
/nix/store/k9sf0hl11sd5mv0yy4yf35yy7mq9if1m-softether-4.25/bin/vpnbridge: interpreter directive changed from "/bin/sh" to "/nix/store/fcxliihmhm2ak9z4890gk0qw63zsbrcx-bash-4.4-p12/bin/sh"
/nix/store/k9sf0hl11sd5mv0yy4yf35yy7mq9if1m-softether-4.25/bin/vpnclient: interpreter directive changed from "/bin/sh" to "/nix/store/fcxliihmhm2ak9z4890gk0qw63zsbrcx-bash-4.4-p12/bin/sh"
/nix/store/k9sf0hl11sd5mv0yy4yf35yy7mq9if1m-softether-4.25/bin/vpncmd: interpreter directive changed from "/bin/sh" to "/nix/store/fcxliihmhm2ak9z4890gk0qw63zsbrcx-bash-4.4-p12/bin/sh"
checking for references to /build in /nix/store/k9sf0hl11sd5mv0yy4yf35yy7mq9if1m-softether-4.25...
/nix/store/k9sf0hl11sd5mv0yy4yf35yy7mq9if1m-softether-4.25
```
