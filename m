From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] librsvg: 2.40.18 -> 2.42.0
Date: Sat, 03 Feb 2018 18:57:39 +0000
Message-ID: <34083.c362844929@nixpkgs.nixlore.dev>
In-Reply-To: <34083@nixpkgs.nixlore.dev>
References: <34083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34083#issuecomment-362844929
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.gsc.io/?key=nixos/nixpkgs.34083&attempt_id=3b237fa9-ca63-4ae6-b488-bc095c0dcd89)

Partial log (click to expand)
```
strip is /nix/store/5qj61lcvzlap87rf6blvf8p577d482bv-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/jphjr7m3z6gvl7wf12qkr8a4p6s8zqa6-librsvg-2.42.2/lib  /nix/store/jphjr7m3z6gvl7wf12qkr8a4p6s8zqa6-librsvg-2.42.2/bin 
patching script interpreter paths in /nix/store/jphjr7m3z6gvl7wf12qkr8a4p6s8zqa6-librsvg-2.42.2
checking for references to /tmp/nix-build-librsvg-2.42.2.drv-0 in /nix/store/jphjr7m3z6gvl7wf12qkr8a4p6s8zqa6-librsvg-2.42.2...
shrinking RPATHs of ELF executables and libraries in /nix/store/d5dvaycy7pzwv3w5pcmhgvhxl7pl3cp8-librsvg-2.42.2-dev
strip is /nix/store/5qj61lcvzlap87rf6blvf8p577d482bv-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/d5dvaycy7pzwv3w5pcmhgvhxl7pl3cp8-librsvg-2.42.2-dev/lib 
patching script interpreter paths in /nix/store/d5dvaycy7pzwv3w5pcmhgvhxl7pl3cp8-librsvg-2.42.2-dev
checking for references to /tmp/nix-build-librsvg-2.42.2.drv-0 in /nix/store/d5dvaycy7pzwv3w5pcmhgvhxl7pl3cp8-librsvg-2.42.2-dev...
/nix/store/jphjr7m3z6gvl7wf12qkr8a4p6s8zqa6-librsvg-2.42.2
```
