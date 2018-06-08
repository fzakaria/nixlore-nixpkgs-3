From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] loadwatch: init at 1.1
Date: Fri, 08 Jun 2018 11:16:27 +0000
Message-ID: <41674.c395730629@nixpkgs.nixlore.dev>
In-Reply-To: <41674@nixpkgs.nixlore.dev>
References: <41674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41674#issuecomment-395730629
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41674&attempt_id=c36800f1-b59c-4315-8d36-bdadc1ee6fd9)

Attempted: loadwatch

Partial log (click to expand)
```
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/20srvin95139xwixac5laypksm1lrxyp-loadwatch-1.1
shrinking /nix/store/20srvin95139xwixac5laypksm1lrxyp-loadwatch-1.1/bin/lw-ctl
shrinking /nix/store/20srvin95139xwixac5laypksm1lrxyp-loadwatch-1.1/bin/loadwatch
strip is /nix/store/qg2agrqkf240s656d207zqhipl0bc2id-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/20srvin95139xwixac5laypksm1lrxyp-loadwatch-1.1/bin
patching script interpreter paths in /nix/store/20srvin95139xwixac5laypksm1lrxyp-loadwatch-1.1
checking for references to /build in /nix/store/20srvin95139xwixac5laypksm1lrxyp-loadwatch-1.1...
/nix/store/20srvin95139xwixac5laypksm1lrxyp-loadwatch-1.1
```
