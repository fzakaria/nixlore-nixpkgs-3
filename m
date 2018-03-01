From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opentx: init at 2.2.0
Date: Thu, 01 Mar 2018 22:41:10 +0000
Message-ID: <32095.c369756469@nixpkgs.nixlore.dev>
In-Reply-To: <32095@nixpkgs.nixlore.dev>
References: <32095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32095#issuecomment-369756469
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.32095&attempt_id=2086cf69-e05a-46cf-b2ae-d24425fa8b07)

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/axm0f1ks8ch94mgpdc4nfg8lk6qbb1l0-opentx-2.2.1
shrinking /nix/store/axm0f1ks8ch94mgpdc4nfg8lk6qbb1l0-opentx-2.2.1/bin/companion22
shrinking /nix/store/axm0f1ks8ch94mgpdc4nfg8lk6qbb1l0-opentx-2.2.1/bin/simulator22
shrinking /nix/store/axm0f1ks8ch94mgpdc4nfg8lk6qbb1l0-opentx-2.2.1/lib/companion22/libopentx-x9d+-simulator.so
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/axm0f1ks8ch94mgpdc4nfg8lk6qbb1l0-opentx-2.2.1/lib  /nix/store/axm0f1ks8ch94mgpdc4nfg8lk6qbb1l0-opentx-2.2.1/bin 
patching script interpreter paths in /nix/store/axm0f1ks8ch94mgpdc4nfg8lk6qbb1l0-opentx-2.2.1
checking for references to /tmp/nix-build-opentx-2.2.1.drv-0 in /nix/store/axm0f1ks8ch94mgpdc4nfg8lk6qbb1l0-opentx-2.2.1...
postPatchMkspecs
/nix/store/axm0f1ks8ch94mgpdc4nfg8lk6qbb1l0-opentx-2.2.1
```
