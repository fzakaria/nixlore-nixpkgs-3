From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Perl packages
Date: Tue, 07 Aug 2018 14:58:55 +0000
Message-ID: <44619.c411087171@nixpkgs.nixlore.dev>
In-Reply-To: <44619@nixpkgs.nixlore.dev>
References: <44619@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44619#issuecomment-411087171
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44619&attempt_id=76012e9d-6633-4a8e-a8bc-830ef72ac3af)

Attempted: perlPackages.FilesysDiskUsage, perlPackages.RESTClient

Partial log (click to expand)
```
stripping (with command strip and flags -S) in /nix/store/8hjrfahyn3r8687yhfbsy4yisbid94p8-perl-REST-Client-273/lib
patching script interpreter paths in /nix/store/8hjrfahyn3r8687yhfbsy4yisbid94p8-perl-REST-Client-273
checking for references to /build in /nix/store/8hjrfahyn3r8687yhfbsy4yisbid94p8-perl-REST-Client-273...
shrinking RPATHs of ELF executables and libraries in /nix/store/diw631c0g575d62mcxdh0bvdlbmjh343-perl-REST-Client-273-devdoc
gzipping man pages under /nix/store/diw631c0g575d62mcxdh0bvdlbmjh343-perl-REST-Client-273-devdoc/share/man/
strip is /nix/store/zrs21zqcchgyabjf4xfimncdq16njizc-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/diw631c0g575d62mcxdh0bvdlbmjh343-perl-REST-Client-273-devdoc
checking for references to /build in /nix/store/diw631c0g575d62mcxdh0bvdlbmjh343-perl-REST-Client-273-devdoc...
/nix/store/4mi307cs72d7hy8fyw4dwbr515h35bi2-perl-Filesys-DiskUsage-0.11
/nix/store/8hjrfahyn3r8687yhfbsy4yisbid94p8-perl-REST-Client-273
```
