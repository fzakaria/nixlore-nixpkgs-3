From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] NewtonsoftJson: only build Newtonsoft.Json.csproj
Date: Sun, 09 Sep 2018 18:26:28 +0000
Message-ID: <46425.c419735002@nixpkgs.nixlore.dev>
In-Reply-To: <46425@nixpkgs.nixlore.dev>
References: <46425@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46425#issuecomment-419735002
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46425&attempt_id=764650c3-9dcf-42d1-8549-23b368c8268b)

Attempted: openra, gdata-sharp, dotnetPackages.Paket, dotnetPackages.FSharpAutoComplete

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/kpk9pmmxagqp7n7qxwr3nsmyb04dxmy0-openra-20180307
gzipping man pages under /nix/store/kpk9pmmxagqp7n7qxwr3nsmyb04dxmy0-openra-20180307/share/man/
patching script interpreter paths in /nix/store/kpk9pmmxagqp7n7qxwr3nsmyb04dxmy0-openra-20180307
/nix/store/gpy3r9ss5ngfkib8ylx7jzgahq7m0x5b-patch-shebangs.sh: line 22: warning: command substitution: ignored null byte in input
/nix/store/gpy3r9ss5ngfkib8ylx7jzgahq7m0x5b-patch-shebangs.sh: line 22: warning: command substitution: ignored null byte in input
/nix/store/kpk9pmmxagqp7n7qxwr3nsmyb04dxmy0-openra-20180307/lib/openra/.launch-game.sh-wrapped: interpreter directive changed from "/bin/sh" to "/nix/store/czx8vkrb9jdgjyz8qfksh10vrnqa723l-bash-4.4-p23/bin/sh"
/nix/store/kpk9pmmxagqp7n7qxwr3nsmyb04dxmy0-openra-20180307/lib/openra/launch-dedicated.sh: interpreter directive changed from "/bin/sh" to "/nix/store/czx8vkrb9jdgjyz8qfksh10vrnqa723l-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/kpk9pmmxagqp7n7qxwr3nsmyb04dxmy0-openra-20180307...
error: build of '/nix/store/7alzda8pvyyigj4iggpy49lmhx552gz1-Paket-1.18.2.drv', '/nix/store/m5ixrpgimsz4jddip14qlnycf5hmq40r-gdata-sharp-2.2.0.0.drv', '/nix/store/msl5y9y0dw2lsyad7gbsfbha9ba0pvjq-FSharp.AutoComplete-0.18.2.drv' failed
```
