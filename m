From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] php: 5.6.35 -> 5.6.36, 7.0.29 -> 7.0.30, 7.1.16 -> 7.1.17
Date: Fri, 27 Apr 2018 08:04:41 +0000
Message-ID: <39591.c384897040@nixpkgs.nixlore.dev>
In-Reply-To: <39591@nixpkgs.nixlore.dev>
References: <39591@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39591#issuecomment-384897040
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39591&attempt_id=873ccdb3-a49f-493c-98f3-77dad7433159)

Attempted: php56, php70, php71

Partial log (click to expand)
```
patching script interpreter paths in /nix/store/v12q5qpsp8i2dc4gv6f6k60livvqhsm8-php-7.0.30-dev
checking for references to /build in /nix/store/v12q5qpsp8i2dc4gv6f6k60livvqhsm8-php-7.0.30-dev...
moving /nix/store/y20a0apafkl28islc9g5463fcr90mgvn-php-7.1.17/sbin/* to /nix/store/y20a0apafkl28islc9g5463fcr90mgvn-php-7.1.17/bin
shrinking RPATHs of ELF executables and libraries in /nix/store/x5yy43n3zyfl3rfpznwr9p0bxh4zahf5-php-7.1.17-dev
strip is /nix/store/j7d4mr0ikv974ig7yzhknpsq288js4bs-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/x5yy43n3zyfl3rfpznwr9p0bxh4zahf5-php-7.1.17-dev
checking for references to /build in /nix/store/x5yy43n3zyfl3rfpznwr9p0bxh4zahf5-php-7.1.17-dev...
/nix/store/zhwz8b9f8i0n07l7pmji712ngqmcrmlp-php-5.6.36
/nix/store/3aridc5jiw2a8l0rx2hz8wvafap5xszj-php-7.0.30
/nix/store/y20a0apafkl28islc9g5463fcr90mgvn-php-7.1.17
```
