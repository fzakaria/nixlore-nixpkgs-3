From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Go cross compilation
Date: Tue, 20 Nov 2018 11:08:55 +0000
Message-ID: <50835.c440235692@nixpkgs.nixlore.dev>
In-Reply-To: <50835@nixpkgs.nixlore.dev>
References: <50835@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50835#issuecomment-440235692
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It works!
```
$ nix build -f . pkgsCross.aarch64-multiplatform.direnv
$ file result-bin/bin/direnv
result-bin/bin/direnv: ELF 64-bit LSB executable, ARM aarch64, version 1 (SYSV), statically linked, Go BuildID=nG-gL3ujTEclGyOfQegN/P27GhGurUDo4GMWE8j0G/gCSZ4SGHbAqTQGhK8hxo/wb8SErh3nWiqQUJtIgB7, not stripped
```
