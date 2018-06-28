From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] thunderbolt: 0.9.2 -> 0.9.3
Date: Thu, 28 Jun 2018 21:25:01 +0000
Message-ID: <42743.c401178160@nixpkgs.nixlore.dev>
In-Reply-To: <42743@nixpkgs.nixlore.dev>
References: <42743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42743#issuecomment-401178160
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42743&attempt_id=22ee6276-9796-4323-91eb-5e5d680faef1)

Attempted: thunderbolt

Partial log (click to expand)
```
shrinking /nix/store/njq4f667zqi6c6yylpjdm3fvkz6zgak0-thunderbolt-0.9.3/bin/tbtacl-write
shrinking /nix/store/njq4f667zqi6c6yylpjdm3fvkz6zgak0-thunderbolt-0.9.3/bin/tbtadm
gzipping man pages under /nix/store/njq4f667zqi6c6yylpjdm3fvkz6zgak0-thunderbolt-0.9.3/share/man/
strip is /nix/store/4qvrxzxa535y8304mk195x50b6p9607d-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/njq4f667zqi6c6yylpjdm3fvkz6zgak0-thunderbolt-0.9.3/bin
patching script interpreter paths in /nix/store/njq4f667zqi6c6yylpjdm3fvkz6zgak0-thunderbolt-0.9.3
/nix/store/njq4f667zqi6c6yylpjdm3fvkz6zgak0-thunderbolt-0.9.3/bin/tbtacl: interpreter directive changed from "/bin/sh" to "/nix/store/8zkg9ac4s4alzyf4a8kfrig1j73z66dw-bash-4.4-p23/bin/sh"
/nix/store/njq4f667zqi6c6yylpjdm3fvkz6zgak0-thunderbolt-0.9.3/bin/tbtxdomain: interpreter directive changed from "/bin/sh" to "/nix/store/8zkg9ac4s4alzyf4a8kfrig1j73z66dw-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/njq4f667zqi6c6yylpjdm3fvkz6zgak0-thunderbolt-0.9.3...
/nix/store/njq4f667zqi6c6yylpjdm3fvkz6zgak0-thunderbolt-0.9.3
```
