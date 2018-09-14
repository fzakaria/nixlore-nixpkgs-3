From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Newtonsoft.Json: 6.0.8 -> 11.0.2
Date: Fri, 14 Sep 2018 23:38:06 +0000
Message-ID: <46679.c421510740@nixpkgs.nixlore.dev>
In-Reply-To: <46679@nixpkgs.nixlore.dev>
References: <46679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46679#issuecomment-421510740
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46679&attempt_id=f74d8437-173a-433d-9e03-c7148a99796d)

Attempted: dotnetPackages.NewtonsoftJson, openra

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/7yzg50y6ibrw25957b0305rm9rnycyd9-openra-20180307
gzipping man pages under /nix/store/7yzg50y6ibrw25957b0305rm9rnycyd9-openra-20180307/share/man/
patching script interpreter paths in /nix/store/7yzg50y6ibrw25957b0305rm9rnycyd9-openra-20180307
/nix/store/7yzg50y6ibrw25957b0305rm9rnycyd9-openra-20180307/lib/openra/launch-dedicated.sh: interpreter directive changed from "/bin/sh" to "/nix/store/czx8vkrb9jdgjyz8qfksh10vrnqa723l-bash-4.4-p23/bin/sh"
/nix/store/7yzg50y6ibrw25957b0305rm9rnycyd9-openra-20180307/lib/openra/.launch-game.sh-wrapped: interpreter directive changed from "/bin/sh" to "/nix/store/czx8vkrb9jdgjyz8qfksh10vrnqa723l-bash-4.4-p23/bin/sh"
/nix/store/gpy3r9ss5ngfkib8ylx7jzgahq7m0x5b-patch-shebangs.sh: line 22: warning: command substitution: ignored null byte in input
/nix/store/gpy3r9ss5ngfkib8ylx7jzgahq7m0x5b-patch-shebangs.sh: line 22: warning: command substitution: ignored null byte in input
checking for references to /build in /nix/store/7yzg50y6ibrw25957b0305rm9rnycyd9-openra-20180307...
/nix/store/jsl9bl7vgvsi4s8ngwpprdyafz6b844x-Newtonsoft.Json-11.0.2
/nix/store/7yzg50y6ibrw25957b0305rm9rnycyd9-openra-20180307
```
