From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openssl: enable parallel building
Date: Sat, 21 Apr 2018 10:16:14 +0000
Message-ID: <39251.c383283267@nixpkgs.nixlore.dev>
In-Reply-To: <39251@nixpkgs.nixlore.dev>
References: <39251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39251#issuecomment-383283267
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39251&attempt_id=b48c2f7d-ac4a-49b0-8dac-5367a693e4b9)

Attempted: openssl

Partial log (click to expand)
```
patching script interpreter paths in /nix/store/xhlwiwcqkjfw5bc5sc2fkx967n1wc3j5-openssl-1.0.2o
checking for references to /build in /nix/store/xhlwiwcqkjfw5bc5sc2fkx967n1wc3j5-openssl-1.0.2o...
shrinking RPATHs of ELF executables and libraries in /nix/store/3mswq4madi85lzfjbq1c91vv12j80iq9-openssl-1.0.2o-man
gzipping man pages under /nix/store/3mswq4madi85lzfjbq1c91vv12j80iq9-openssl-1.0.2o-man/share/man/
patching script interpreter paths in /nix/store/3mswq4madi85lzfjbq1c91vv12j80iq9-openssl-1.0.2o-man
checking for references to /build in /nix/store/3mswq4madi85lzfjbq1c91vv12j80iq9-openssl-1.0.2o-man...
shrinking RPATHs of ELF executables and libraries in /nix/store/2lmm0b5svwvx9bndwib28xxk82cz7yl7-openssl-1.0.2o-debug
patching script interpreter paths in /nix/store/2lmm0b5svwvx9bndwib28xxk82cz7yl7-openssl-1.0.2o-debug
checking for references to /build in /nix/store/2lmm0b5svwvx9bndwib28xxk82cz7yl7-openssl-1.0.2o-debug...
/nix/store/i4gjrpafzfp4igdl60dp9xpagnz6kgvb-openssl-1.0.2o-bin
```
