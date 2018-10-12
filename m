From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] deepin.dde-api: init at 3.1.30
Date: Fri, 12 Oct 2018 11:23:47 +0000
Message-ID: <48262.c429293611@nixpkgs.nixlore.dev>
In-Reply-To: <48262@nixpkgs.nixlore.dev>
References: <48262@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48262#issuecomment-429293611
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48262&attempt_id=fae4a296-ef3b-4e16-ad77-b1390e098ee5)

Attempted: deepin.go-gir-generator, deepin.dde-api

Partial log (click to expand)
```
patching script interpreter paths in /nix/store/x8si8khf1d8dws9vh2z039vbj8j8k6bb-dde-api-3.1.30-bin
checking for references to /build in /nix/store/x8si8khf1d8dws9vh2z039vbj8j8k6bb-dde-api-3.1.30-bin...
cannot find section .dynamic
shrinking RPATHs of ELF executables and libraries in /nix/store/54yizwlgb2xag7481423kh202zq5m5zv-dde-api-3.1.30
strip is /nix/store/dxf1m7dhc4qb655bdljc1fsd74v1nag3-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/54yizwlgb2xag7481423kh202zq5m5zv-dde-api-3.1.30
checking for references to /build in /nix/store/54yizwlgb2xag7481423kh202zq5m5zv-dde-api-3.1.30...
postPatchMkspecs
/nix/store/sdwa6qrxa3qxmvn55zkc5yl4961wmswk-go-gir-generator-1.0.4
/nix/store/x8si8khf1d8dws9vh2z039vbj8j8k6bb-dde-api-3.1.30-bin
```
