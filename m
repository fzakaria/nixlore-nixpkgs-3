From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kubicorn: init at 4c7f3623
Date: Fri, 26 Oct 2018 21:21:02 +0000
Message-ID: <49194.c433546911@nixpkgs.nixlore.dev>
In-Reply-To: <49194@nixpkgs.nixlore.dev>
References: <49194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49194#issuecomment-433546911
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49194&attempt_id=a12d3f68-2bd5-4304-b381-7e3f29a4b20c)

Attempted: kubicorn

Partial log (click to expand)
```
github.com/kubicorn/kubicorn
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/111dzjvkp113lxrxvs09jw165fmfpqwi-kubicorn-2018-10-13-4c7f362-bin
shrinking /nix/store/111dzjvkp113lxrxvs09jw165fmfpqwi-kubicorn-2018-10-13-4c7f362-bin/bin/kubicorn
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/111dzjvkp113lxrxvs09jw165fmfpqwi-kubicorn-2018-10-13-4c7f362-bin/bin
patching script interpreter paths in /nix/store/111dzjvkp113lxrxvs09jw165fmfpqwi-kubicorn-2018-10-13-4c7f362-bin
checking for references to /build in /nix/store/111dzjvkp113lxrxvs09jw165fmfpqwi-kubicorn-2018-10-13-4c7f362-bin...
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
```
