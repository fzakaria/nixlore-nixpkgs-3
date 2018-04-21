From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libLAS: build with LASzip support
Date: Sat, 21 Apr 2018 09:07:53 +0000
Message-ID: <39284.c383279788@nixpkgs.nixlore.dev>
In-Reply-To: <39284@nixpkgs.nixlore.dev>
References: <39284@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39284#issuecomment-383279788
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39284&attempt_id=dd8e1bca-0691-4dcf-9d4f-9fe2e6a6e832)

Attempted: libLAS

Partial log (click to expand)
```
shrinking /nix/store/if0ad0zn3rzjqcp0821i4r7xr27ppqxg-libLAS-1.8.1/bin/las2col
shrinking /nix/store/if0ad0zn3rzjqcp0821i4r7xr27ppqxg-libLAS-1.8.1/bin/las2pg
shrinking /nix/store/if0ad0zn3rzjqcp0821i4r7xr27ppqxg-libLAS-1.8.1/bin/lasblock
shrinking /nix/store/if0ad0zn3rzjqcp0821i4r7xr27ppqxg-libLAS-1.8.1/bin/ts2las
shrinking /nix/store/if0ad0zn3rzjqcp0821i4r7xr27ppqxg-libLAS-1.8.1/bin/las2txt
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/if0ad0zn3rzjqcp0821i4r7xr27ppqxg-libLAS-1.8.1/lib  /nix/store/if0ad0zn3rzjqcp0821i4r7xr27ppqxg-libLAS-1.8.1/bin
patching script interpreter paths in /nix/store/if0ad0zn3rzjqcp0821i4r7xr27ppqxg-libLAS-1.8.1
/nix/store/if0ad0zn3rzjqcp0821i4r7xr27ppqxg-libLAS-1.8.1/bin/liblas-config: interpreter directive changed from "/bin/sh" to "/nix/store/xn5gv3lpfy91yvfy9b0i7klfcxh9xskz-bash-4.4-p19/bin/sh"
checking for references to /build in /nix/store/if0ad0zn3rzjqcp0821i4r7xr27ppqxg-libLAS-1.8.1...
```
