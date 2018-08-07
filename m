From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Perl packages
Date: Tue, 07 Aug 2018 14:59:07 +0000
Message-ID: <44619.c411087265@nixpkgs.nixlore.dev>
In-Reply-To: <44619@nixpkgs.nixlore.dev>
References: <44619@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44619#issuecomment-411087265
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44619&attempt_id=0603f5af-f1ba-432c-9480-ebb31b2e5c7c)

Attempted: perlPackages.FilesysDiskUsage, perlPackages.RESTClient

Partial log (click to expand)
```
stripping (with command strip and flags -S) in /nix/store/b45g7m9swq6wlfji16q7vjn85f3mgicv-perl-REST-Client-273/lib
patching script interpreter paths in /nix/store/b45g7m9swq6wlfji16q7vjn85f3mgicv-perl-REST-Client-273
checking for references to /build in /nix/store/b45g7m9swq6wlfji16q7vjn85f3mgicv-perl-REST-Client-273...
shrinking RPATHs of ELF executables and libraries in /nix/store/86hb5482hdk98l75w6w74g3pl0c48cqa-perl-REST-Client-273-devdoc
gzipping man pages under /nix/store/86hb5482hdk98l75w6w74g3pl0c48cqa-perl-REST-Client-273-devdoc/share/man/
strip is /nix/store/1hi76hr87bd1y1q1qjk0lv8nmcjip1c8-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/86hb5482hdk98l75w6w74g3pl0c48cqa-perl-REST-Client-273-devdoc
checking for references to /build in /nix/store/86hb5482hdk98l75w6w74g3pl0c48cqa-perl-REST-Client-273-devdoc...
/nix/store/rmbavfg1s31qypl0m7204hhacwxfxilj-perl-Filesys-DiskUsage-0.11
/nix/store/b45g7m9swq6wlfji16q7vjn85f3mgicv-perl-REST-Client-273
```
