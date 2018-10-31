From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [18.03] openjpeg: adding patch for CVE-2018-7648
Date: Wed, 31 Oct 2018 20:09:29 +0000
Message-ID: <49550.c434830257@nixpkgs.nixlore.dev>
In-Reply-To: <49550@nixpkgs.nixlore.dev>
References: <49550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49550#issuecomment-434830257
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49550&attempt_id=63dd4646-dc3f-43bb-a702-507b87b8637b)

Attempted: openjpeg

Partial log (click to expand)
```
strip is /nix/store/k8b9hqv58dd1z0j4ikak24ykndcm91s6-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/cd3wk801a1p9vd91xvzkspa41x4gr80w-openjpeg-2.3.0/lib  /nix/store/cd3wk801a1p9vd91xvzkspa41x4gr80w-openjpeg-2.3.0/bin
patching script interpreter paths in /nix/store/cd3wk801a1p9vd91xvzkspa41x4gr80w-openjpeg-2.3.0
checking for references to /build in /nix/store/cd3wk801a1p9vd91xvzkspa41x4gr80w-openjpeg-2.3.0...
shrinking RPATHs of ELF executables and libraries in /nix/store/yy0x610v82x50d0wxisj5jsbk9wh4c20-openjpeg-2.3.0-dev
strip is /nix/store/k8b9hqv58dd1z0j4ikak24ykndcm91s6-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/yy0x610v82x50d0wxisj5jsbk9wh4c20-openjpeg-2.3.0-dev/lib
patching script interpreter paths in /nix/store/yy0x610v82x50d0wxisj5jsbk9wh4c20-openjpeg-2.3.0-dev
checking for references to /build in /nix/store/yy0x610v82x50d0wxisj5jsbk9wh4c20-openjpeg-2.3.0-dev...
/nix/store/cd3wk801a1p9vd91xvzkspa41x4gr80w-openjpeg-2.3.0
```
