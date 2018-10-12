From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] deepin.dde-api: init at 3.1.30
Date: Fri, 12 Oct 2018 12:14:35 +0000
Message-ID: <48262.c429305503@nixpkgs.nixlore.dev>
In-Reply-To: <48262@nixpkgs.nixlore.dev>
References: <48262@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48262#issuecomment-429305503
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48262&attempt_id=9f7985a8-5b69-49b9-8831-59395b4dff22)

Attempted: deepin.go-gir-generator, deepin.dde-api

Partial log (click to expand)
```
patching script interpreter paths in /nix/store/dx7sv428zxl786vbrlpkmc7mnfj7m451-dde-api-3.1.30-bin
checking for references to /build in /nix/store/dx7sv428zxl786vbrlpkmc7mnfj7m451-dde-api-3.1.30-bin...
cannot find section .dynamic
shrinking RPATHs of ELF executables and libraries in /nix/store/xa1wal3d3brq3zbyzv5kzq0nn59x03v2-dde-api-3.1.30
strip is /nix/store/428gs2z4b8f9byvghzlpbjwjb3a7jwxx-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/xa1wal3d3brq3zbyzv5kzq0nn59x03v2-dde-api-3.1.30
checking for references to /build in /nix/store/xa1wal3d3brq3zbyzv5kzq0nn59x03v2-dde-api-3.1.30...
postPatchMkspecs
/nix/store/l3b0miad0xhs531x4mzv4xnxznmxlqdf-go-gir-generator-1.0.4
/nix/store/dx7sv428zxl786vbrlpkmc7mnfj7m451-dde-api-3.1.30-bin
```
