From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] {cc,bintools}-wrapper: fix removal of unsupported hardening flags
Date: Sat, 14 Apr 2018 18:34:35 +0000
Message-ID: <38941.c381350229@nixpkgs.nixlore.dev>
In-Reply-To: <38941@nixpkgs.nixlore.dev>
References: <38941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38941#issuecomment-381350229
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38941&attempt_id=bc7efdd1-7bbf-4dca-b58e-07e87570f888)

Attempted: stdenv

Partial log (click to expand)
```
shrinking /nix/store/bq1xnvq1x8rgyv78j9xiq4vphpkp1p4v-findutils-4.6.0/libexec/code
shrinking /nix/store/bq1xnvq1x8rgyv78j9xiq4vphpkp1p4v-findutils-4.6.0/libexec/bigram
gzipping man pages under /nix/store/bq1xnvq1x8rgyv78j9xiq4vphpkp1p4v-findutils-4.6.0/share/man/
strip is /nix/store/d1prcspbh2qsviipvnaxizcj8l3g7fpw-bootstrap-tools/bin/strip
stripping (with command strip and flags -S) in /nix/store/bq1xnvq1x8rgyv78j9xiq4vphpkp1p4v-findutils-4.6.0/libexec  /nix/store/bq1xnvq1x8rgyv78j9xiq4vphpkp1p4v-findutils-4.6.0/bin 
checking for references to /build in /nix/store/bq1xnvq1x8rgyv78j9xiq4vphpkp1p4v-findutils-4.6.0...
shrinking RPATHs of ELF executables and libraries in /nix/store/81d27scszz5210p3lji66g6zyj4c1gfg-findutils-4.6.0-info
strip is /nix/store/d1prcspbh2qsviipvnaxizcj8l3g7fpw-bootstrap-tools/bin/strip
checking for references to /build in /nix/store/81d27scszz5210p3lji66g6zyj4c1gfg-findutils-4.6.0-info...
building '/nix/store/74cl24469l86a95n09ln644g7rj64ph8-stdenv-linux.drv'...
```
