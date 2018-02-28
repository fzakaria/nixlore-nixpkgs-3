From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] perlPackages.Test-Pod-No404s: init at 0.02
Date: Wed, 28 Feb 2018 11:13:50 +0000
Message-ID: <36113.c369207699@nixpkgs.nixlore.dev>
In-Reply-To: <36113@nixpkgs.nixlore.dev>
References: <36113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36113#issuecomment-369207699
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36113&attempt_id=97c3d99f-bc61-4115-aea3-0b44a57dd256)

Partial log (click to expand)
```
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/zs3xa0np0qvx5ax78xf0kwsc87imp31i-perl-Test-Pod-No404s-0.02/lib 
patching script interpreter paths in /nix/store/zs3xa0np0qvx5ax78xf0kwsc87imp31i-perl-Test-Pod-No404s-0.02
checking for references to /tmp/nix-build-perl-Test-Pod-No404s-0.02.drv-0 in /nix/store/zs3xa0np0qvx5ax78xf0kwsc87imp31i-perl-Test-Pod-No404s-0.02...
shrinking RPATHs of ELF executables and libraries in /nix/store/7q05afxfp8hg8cm61kx88691mpgsg33x-perl-Test-Pod-No404s-0.02-devdoc
gzipping man pages under /nix/store/7q05afxfp8hg8cm61kx88691mpgsg33x-perl-Test-Pod-No404s-0.02-devdoc/share/man/
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
patching script interpreter paths in /nix/store/7q05afxfp8hg8cm61kx88691mpgsg33x-perl-Test-Pod-No404s-0.02-devdoc
checking for references to /tmp/nix-build-perl-Test-Pod-No404s-0.02.drv-0 in /nix/store/7q05afxfp8hg8cm61kx88691mpgsg33x-perl-Test-Pod-No404s-0.02-devdoc...
/nix/store/zs3xa0np0qvx5ax78xf0kwsc87imp31i-perl-Test-Pod-No404s-0.02
```
