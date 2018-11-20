From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] openssl: 1.1.1a, 1.0.2q - security fixes
Date: Tue, 20 Nov 2018 20:58:26 +0000
Message-ID: <50856.c440427066@nixpkgs.nixlore.dev>
In-Reply-To: <50856@nixpkgs.nixlore.dev>
References: <50856@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50856#issuecomment-440427066
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50856&attempt_id=7578dc67-2f0d-4c05-ab28-8de7d469b2fe)

Attempted: openssl

Partial log (click to expand)
```
patching script interpreter paths in /nix/store/py5smr4x7c8vi0db164bkp13f5sf5w2r-openssl-1.0.2q
checking for references to /build in /nix/store/py5smr4x7c8vi0db164bkp13f5sf5w2r-openssl-1.0.2q...
shrinking RPATHs of ELF executables and libraries in /nix/store/k4l45drnmncblsr92v8rdspv4g8cr3v3-openssl-1.0.2q-man
gzipping man pages under /nix/store/k4l45drnmncblsr92v8rdspv4g8cr3v3-openssl-1.0.2q-man/share/man/
patching script interpreter paths in /nix/store/k4l45drnmncblsr92v8rdspv4g8cr3v3-openssl-1.0.2q-man
checking for references to /build in /nix/store/k4l45drnmncblsr92v8rdspv4g8cr3v3-openssl-1.0.2q-man...
shrinking RPATHs of ELF executables and libraries in /nix/store/26ys07j6vvn3w6qhhv2hhq7f2lzwzpw3-openssl-1.0.2q-debug
patching script interpreter paths in /nix/store/26ys07j6vvn3w6qhhv2hhq7f2lzwzpw3-openssl-1.0.2q-debug
checking for references to /build in /nix/store/26ys07j6vvn3w6qhhv2hhq7f2lzwzpw3-openssl-1.0.2q-debug...
/nix/store/vvm587yf2dc4xl9vj07lrxc2z5vgslb9-openssl-1.0.2q-bin
```
