From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] exim: add optional support for PAM
Date: Mon, 17 Sep 2018 08:49:43 +0000
Message-ID: <46744.c421931840@nixpkgs.nixlore.dev>
In-Reply-To: <46744@nixpkgs.nixlore.dev>
References: <46744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46744#issuecomment-421931840
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46744&attempt_id=ee6752a3-1a92-404d-9ef0-d5bdba503d42)

Attempted: exim

Partial log (click to expand)
```
gzipping man pages under /nix/store/scjpky8d5gp50j4jnjrflp09i817z2yq-exim-4.91/share/man/
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/scjpky8d5gp50j4jnjrflp09i817z2yq-exim-4.91/bin
patching script interpreter paths in /nix/store/scjpky8d5gp50j4jnjrflp09i817z2yq-exim-4.91
/nix/store/scjpky8d5gp50j4jnjrflp09i817z2yq-exim-4.91/bin/exim_checkaccess: interpreter directive changed from " /bin/sh" to "/nix/store/czx8vkrb9jdgjyz8qfksh10vrnqa723l-bash-4.4-p23/bin/sh"
/nix/store/scjpky8d5gp50j4jnjrflp09i817z2yq-exim-4.91/bin/exiwhat: interpreter directive changed from " /bin/sh" to "/nix/store/czx8vkrb9jdgjyz8qfksh10vrnqa723l-bash-4.4-p23/bin/sh"
/nix/store/scjpky8d5gp50j4jnjrflp09i817z2yq-exim-4.91/bin/exinext: interpreter directive changed from " /bin/sh" to "/nix/store/czx8vkrb9jdgjyz8qfksh10vrnqa723l-bash-4.4-p23/bin/sh"
/nix/store/scjpky8d5gp50j4jnjrflp09i817z2yq-exim-4.91/bin/exicyclog: interpreter directive changed from " /bin/sh" to "/nix/store/czx8vkrb9jdgjyz8qfksh10vrnqa723l-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/scjpky8d5gp50j4jnjrflp09i817z2yq-exim-4.91...
/nix/store/scjpky8d5gp50j4jnjrflp09i817z2yq-exim-4.91
```
