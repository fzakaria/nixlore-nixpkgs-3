From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] srtp: 2.1.0 -> 2.2.0
Date: Mon, 21 May 2018 00:30:00 +0000
Message-ID: <40849.c390524992@nixpkgs.nixlore.dev>
In-Reply-To: <40849@nixpkgs.nixlore.dev>
References: <40849@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40849#issuecomment-390524992
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40849&attempt_id=1c67e53c-75d1-4732-b86e-0e2faefbda71)

Attempted: srtp

Partial log (click to expand)
```
/nix/store/nnkwjkcjqw94knaxpzwl7sysx72xab3z-coreutils-8.29/bin/install -c -d /nix/store/7q2dq4hvmy8h6gfj955nz8p68g20kfm5-libsrtp-2.2.0/lib/pkgconfig
cp ./libsrtp2.pc /nix/store/7q2dq4hvmy8h6gfj955nz8p68g20kfm5-libsrtp-2.2.0/lib/pkgconfig/
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/7q2dq4hvmy8h6gfj955nz8p68g20kfm5-libsrtp-2.2.0
shrinking /nix/store/7q2dq4hvmy8h6gfj955nz8p68g20kfm5-libsrtp-2.2.0/lib/libsrtp2.so.1
strip is /nix/store/8yfik687kfccisxnad42j19lfb7ij9b4-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/7q2dq4hvmy8h6gfj955nz8p68g20kfm5-libsrtp-2.2.0/lib
patching script interpreter paths in /nix/store/7q2dq4hvmy8h6gfj955nz8p68g20kfm5-libsrtp-2.2.0
checking for references to /build in /nix/store/7q2dq4hvmy8h6gfj955nz8p68g20kfm5-libsrtp-2.2.0...
/nix/store/7q2dq4hvmy8h6gfj955nz8p68g20kfm5-libsrtp-2.2.0
```
