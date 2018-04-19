From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dust: init at 0.2.3
Date: Thu, 19 Apr 2018 13:46:57 +0000
Message-ID: <39123.c382741983@nixpkgs.nixlore.dev>
In-Reply-To: <39123@nixpkgs.nixlore.dev>
References: <39123@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39123#issuecomment-382741983
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39123&attempt_id=97e212f3-77a2-4724-960e-ac359428771a)

Attempted: du-dust

Partial log (click to expand)
```
cp: -r not specified; omitting directory 'target/release/.fingerprint'
cp: -r not specified; omitting directory 'target/release/build'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/jw231h5l94cfirn61dm0x2nqgxhqfbbl-dust-0.2.3
shrinking /nix/store/jw231h5l94cfirn61dm0x2nqgxhqfbbl-dust-0.2.3/bin/dust
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/jw231h5l94cfirn61dm0x2nqgxhqfbbl-dust-0.2.3/bin
patching script interpreter paths in /nix/store/jw231h5l94cfirn61dm0x2nqgxhqfbbl-dust-0.2.3
checking for references to /build in /nix/store/jw231h5l94cfirn61dm0x2nqgxhqfbbl-dust-0.2.3...
/nix/store/jw231h5l94cfirn61dm0x2nqgxhqfbbl-dust-0.2.3
```
