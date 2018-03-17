From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] languagetool: 3.9 -> 4.0
Date: Sat, 17 Mar 2018 07:32:28 +0000
Message-ID: <37226.c373900996@nixpkgs.nixlore.dev>
In-Reply-To: <37226@nixpkgs.nixlore.dev>
References: <37226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37226#issuecomment-373900996
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37226&attempt_id=7b814258-c42f-4b9f-8a27-638ddac006f1)

Attempted: languagetool

Partial log (click to expand)
```
no Makefile, doing nothing
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/6nxvgxldrjd8602kv7kpi87xiar9qzz2-LanguageTool-4.0
strip is /nix/store/fzcs0fn6bb04m82frhlb78nc03ny3w55-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/6nxvgxldrjd8602kv7kpi87xiar9qzz2-LanguageTool-4.0/bin 
patching script interpreter paths in /nix/store/6nxvgxldrjd8602kv7kpi87xiar9qzz2-LanguageTool-4.0
/nix/store/6nxvgxldrjd8602kv7kpi87xiar9qzz2-LanguageTool-4.0/share/testrules.sh: interpreter directive changed from "/bin/sh" to "/nix/store/q1g0rl8zfmz7r371fp5p42p4acmv297d-bash-4.4-p19/bin/sh"
checking for references to /tmp/nix-build-LanguageTool-4.0.drv-0 in /nix/store/6nxvgxldrjd8602kv7kpi87xiar9qzz2-LanguageTool-4.0...
/nix/store/6nxvgxldrjd8602kv7kpi87xiar9qzz2-LanguageTool-4.0
```
