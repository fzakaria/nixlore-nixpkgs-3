From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jackett: 0.8.1014 -> 0.8.1070
Date: Thu, 14 Jun 2018 12:54:22 +0000
Message-ID: <42007.c397284623@nixpkgs.nixlore.dev>
In-Reply-To: <42007@nixpkgs.nixlore.dev>
References: <42007@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42007#issuecomment-397284623
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42007&attempt_id=81242551-f91e-4b23-b41a-501de0e6651e)

Attempted: jackett

Partial log (click to expand)
```
installing
post-installation fixup
strip is /nix/store/yyak5sjv68n9vdgnkd2cb5djk1l9sqj5-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/09svj4xixsrkcdkm0iwvx4r320ik29zz-jackett-0.8.1070/bin
patching script interpreter paths in /nix/store/09svj4xixsrkcdkm0iwvx4r320ik29zz-jackett-0.8.1070
/nix/store/gpy3r9ss5ngfkib8ylx7jzgahq7m0x5b-patch-shebangs.sh: line 22: warning: command substitution: ignored null byte in input
/nix/store/gpy3r9ss5ngfkib8ylx7jzgahq7m0x5b-patch-shebangs.sh: line 22: warning: command substitution: ignored null byte in input
/nix/store/gpy3r9ss5ngfkib8ylx7jzgahq7m0x5b-patch-shebangs.sh: line 22: warning: command substitution: ignored null byte in input
/nix/store/09svj4xixsrkcdkm0iwvx4r320ik29zz-jackett-0.8.1070/share/jackett-0.8.1070/install_service_macos: interpreter directive changed from "/bin/bash" to "/nix/store/9gghkkqhn6v7dvpf2319qvrxkkw03vwr-bash-4.4-p19/bin/bash"
/nix/store/09svj4xixsrkcdkm0iwvx4r320ik29zz-jackett-0.8.1070
```
