From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] compton, compton-git: Merge derivations and update version
Date: Wed, 29 Aug 2018 03:02:24 +0000
Message-ID: <45729.c416808220@nixpkgs.nixlore.dev>
In-Reply-To: <45729@nixpkgs.nixlore.dev>
References: <45729@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45729#issuecomment-416808220
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45729&attempt_id=63eff403-2d5a-48bf-ae46-b815d53b9cd8)

Attempted: compton, compton-git

Partial log (click to expand)
```
gzipping man pages under /nix/store/zm49k5m63xvdbwx1nkcs87a6cfm2srmm-compton-git-2018-08-14/share/man/
/nix/store/ifrjy5szinbs9zs4mbdk3r221dgx5n2h-compton-0.1_beta2.5/bin/.compton-trans-wrapped: interpreter directive changed from "/bin/sh" to "/nix/store/czx8vkrb9jdgjyz8qfksh10vrnqa723l-bash-4.4-p23/bin/sh"
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/zm49k5m63xvdbwx1nkcs87a6cfm2srmm-compton-git-2018-08-14/bin
checking for references to /build in /nix/store/ifrjy5szinbs9zs4mbdk3r221dgx5n2h-compton-0.1_beta2.5...
patching script interpreter paths in /nix/store/zm49k5m63xvdbwx1nkcs87a6cfm2srmm-compton-git-2018-08-14
/nix/store/zm49k5m63xvdbwx1nkcs87a6cfm2srmm-compton-git-2018-08-14/bin/.compton-trans-wrapped: interpreter directive changed from "/bin/sh" to "/nix/store/czx8vkrb9jdgjyz8qfksh10vrnqa723l-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/zm49k5m63xvdbwx1nkcs87a6cfm2srmm-compton-git-2018-08-14...
/nix/store/ifrjy5szinbs9zs4mbdk3r221dgx5n2h-compton-0.1_beta2.5
/nix/store/zm49k5m63xvdbwx1nkcs87a6cfm2srmm-compton-git-2018-08-14
```
