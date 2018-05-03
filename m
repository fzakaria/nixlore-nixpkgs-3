From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Miscellaneous cleanups
Date: Thu, 03 May 2018 17:56:40 +0000
Message-ID: <39907.c386382435@nixpkgs.nixlore.dev>
In-Reply-To: <39907@nixpkgs.nixlore.dev>
References: <39907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39907#issuecomment-386382435
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39907&attempt_id=be81eaef-c6ed-489a-a191-13cfe1e218ea)

Attempted: trash-cli

The following builds were skipped because they don't evaluate on x86_64-darwin: linux

Partial log (click to expand)
```
wrapping `/nix/store/3h83x4jvpibrw76dsg8hkfyisbrgg0gh-trash-cli-0.17.1.14/bin/.trash-restore-wrapped'...
wrapping `/nix/store/3h83x4jvpibrw76dsg8hkfyisbrgg0gh-trash-cli-0.17.1.14/bin/.trash-rm-wrapped'...
wrapping `/nix/store/3h83x4jvpibrw76dsg8hkfyisbrgg0gh-trash-cli-0.17.1.14/bin/.trash-wrapped'...
running install tests
...........................................................................................................S................................................................................................
----------------------------------------------------------------------
Ran 204 tests in 0.802s

OK (SKIP=1)
/nix/store/3h83x4jvpibrw76dsg8hkfyisbrgg0gh-trash-cli-0.17.1.14
```
