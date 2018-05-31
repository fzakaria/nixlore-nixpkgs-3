From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lz4: 131 -> 1.8.2
Date: Thu, 31 May 2018 01:27:07 +0000
Message-ID: <41293.c393372325@nixpkgs.nixlore.dev>
In-Reply-To: <41293@nixpkgs.nixlore.dev>
References: <41293@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41293#issuecomment-393372325
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41293&attempt_id=e5ba6423-3169-4061-ab19-4b0dd257a7e7)

Attempted: lz4

Partial log (click to expand)
```
strip is /nix/store/8yfik687kfccisxnad42j19lfb7ij9b4-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/kr2m6s3ccp78r0ixawgky3kysm5zfh77-lz4-1.8.2/lib  /nix/store/kr2m6s3ccp78r0ixawgky3kysm5zfh77-lz4-1.8.2/bin
patching script interpreter paths in /nix/store/kr2m6s3ccp78r0ixawgky3kysm5zfh77-lz4-1.8.2
checking for references to /build in /nix/store/kr2m6s3ccp78r0ixawgky3kysm5zfh77-lz4-1.8.2...
shrinking RPATHs of ELF executables and libraries in /nix/store/4qc9j7hlizpxvm95whqiszjh48ykz48x-lz4-1.8.2-dev
strip is /nix/store/8yfik687kfccisxnad42j19lfb7ij9b4-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/4qc9j7hlizpxvm95whqiszjh48ykz48x-lz4-1.8.2-dev/lib
patching script interpreter paths in /nix/store/4qc9j7hlizpxvm95whqiszjh48ykz48x-lz4-1.8.2-dev
checking for references to /build in /nix/store/4qc9j7hlizpxvm95whqiszjh48ykz48x-lz4-1.8.2-dev...
/nix/store/kr2m6s3ccp78r0ixawgky3kysm5zfh77-lz4-1.8.2
```
