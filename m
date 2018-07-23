From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [18.03] neomutt: 20180223 -> 20180716
Date: Mon, 23 Jul 2018 19:31:23 +0000
Message-ID: <44024.c407174232@nixpkgs.nixlore.dev>
In-Reply-To: <44024@nixpkgs.nixlore.dev>
References: <44024@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44024#issuecomment-407174232
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44024&attempt_id=83d99f09-7992-4352-8f0e-d3b8421c5151)

Attempted: neomutt

Partial log (click to expand)
```
stripping (with command strip and flags -S) in /nix/store/0xk1zryki59fm9fbjkiak04sz9dspcg0-neomutt-20180716/libexec  /nix/store/0xk1zryki59fm9fbjkiak04sz9dspcg0-neomutt-20180716/bin
patching script interpreter paths in /nix/store/0xk1zryki59fm9fbjkiak04sz9dspcg0-neomutt-20180716
/nix/store/0xk1zryki59fm9fbjkiak04sz9dspcg0-neomutt-20180716/libexec/neomutt/smime_keys: interpreter directive changed from " /usr/bin/perl -w" to "/nix/store/l77x5q2wlgyklkgbd6x9ngyzpkb3k8i1-perl-5.24.3/bin/perl -w"
/nix/store/0xk1zryki59fm9fbjkiak04sz9dspcg0-neomutt-20180716/share/doc/neomutt/keybase/verify.sh: interpreter directive changed from "/bin/sh" to "/nix/store/i7pgaclm3qrcm9gpqxb5mbw9wsn7prd0-bash-4.4-p12/bin/sh"
/nix/store/0xk1zryki59fm9fbjkiak04sz9dspcg0-neomutt-20180716/share/doc/neomutt/keybase/pgpverify.sh: interpreter directive changed from "/bin/sh" to "/nix/store/i7pgaclm3qrcm9gpqxb5mbw9wsn7prd0-bash-4.4-p12/bin/sh"
/nix/store/0xk1zryki59fm9fbjkiak04sz9dspcg0-neomutt-20180716/share/doc/neomutt/keybase/pgpdecrypt.sh: interpreter directive changed from "/bin/sh" to "/nix/store/i7pgaclm3qrcm9gpqxb5mbw9wsn7prd0-bash-4.4-p12/bin/sh"
/nix/store/0xk1zryki59fm9fbjkiak04sz9dspcg0-neomutt-20180716/share/doc/neomutt/keybase/install.sh: interpreter directive changed from "/bin/sh" to "/nix/store/i7pgaclm3qrcm9gpqxb5mbw9wsn7prd0-bash-4.4-p12/bin/sh"
/nix/store/0xk1zryki59fm9fbjkiak04sz9dspcg0-neomutt-20180716/share/doc/neomutt/keybase/decrypt.sh: interpreter directive changed from "/bin/sh" to "/nix/store/i7pgaclm3qrcm9gpqxb5mbw9wsn7prd0-bash-4.4-p12/bin/sh"
checking for references to /build in /nix/store/0xk1zryki59fm9fbjkiak04sz9dspcg0-neomutt-20180716...
/nix/store/0xk1zryki59fm9fbjkiak04sz9dspcg0-neomutt-20180716
```
