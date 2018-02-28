From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nxproxy: 3.5.0.32 -> 3.5.0.33
Date: Wed, 28 Feb 2018 07:57:06 +0000
Message-ID: <35928.c369151847@nixpkgs.nixlore.dev>
In-Reply-To: <35928@nixpkgs.nixlore.dev>
References: <35928@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35928#issuecomment-369151847
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35928&attempt_id=2bbb419b-542f-426a-85a6-3ede5c12338d)

Partial log (click to expand)
```
/nix/store/yin8g6lz9qbfva2j7x8y5pd4rvdfdw2d-coreutils-8.29/bin/install -c -m 644 man/nxproxy.1 /nix/store/xxaq8gn26dz5ykc6s7xvjq4xqqffdrj7-nxproxy-3.5.0.33/share/man/man1/nxproxy.1
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/xxaq8gn26dz5ykc6s7xvjq4xqqffdrj7-nxproxy-3.5.0.33
shrinking /nix/store/xxaq8gn26dz5ykc6s7xvjq4xqqffdrj7-nxproxy-3.5.0.33/bin/nxproxy
gzipping man pages under /nix/store/xxaq8gn26dz5ykc6s7xvjq4xqqffdrj7-nxproxy-3.5.0.33/share/man/
strip is /nix/store/viv0il4zpdqj4p7yamwbmn2k9pb8dcnv-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/xxaq8gn26dz5ykc6s7xvjq4xqqffdrj7-nxproxy-3.5.0.33/bin
patching script interpreter paths in /nix/store/xxaq8gn26dz5ykc6s7xvjq4xqqffdrj7-nxproxy-3.5.0.33
checking for references to /build in /nix/store/xxaq8gn26dz5ykc6s7xvjq4xqqffdrj7-nxproxy-3.5.0.33...
/nix/store/xxaq8gn26dz5ykc6s7xvjq4xqqffdrj7-nxproxy-3.5.0.33
```
