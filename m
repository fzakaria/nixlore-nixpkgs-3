From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bat: fix build on darwin
Date: Sat, 03 Nov 2018 00:22:29 +0000
Message-ID: <49661.c435544831@nixpkgs.nixlore.dev>
In-Reply-To: <49661@nixpkgs.nixlore.dev>
References: <49661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49661#issuecomment-435544831
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49661&attempt_id=f8106786-5c7e-4950-945a-30b12a24c40b)

Attempted: bat

Partial log (click to expand)
```
these derivations will be built:
  /nix/store/4k30h32d55793g7p093vf8n987ny4vir-bat-0.8.0.drv
building '/nix/store/4k30h32d55793g7p093vf8n987ny4vir-bat-0.8.0.drv'...
/nix/store/ic9jk332yd71lwvgdwsi8jh4jjmw5j63-cctools-binutils-darwin-wrapper/nix-support/setup-hook: fork: retry: Resource temporarily unavailable
/nix/store/ic9jk332yd71lwvgdwsi8jh4jjmw5j63-cctools-binutils-darwin-wrapper/nix-support/setup-hook: fork: retry: Resource temporarily unavailable
/nix/store/ic9jk332yd71lwvgdwsi8jh4jjmw5j63-cctools-binutils-darwin-wrapper/nix-support/setup-hook: fork: retry: Resource temporarily unavailable
/nix/store/ic9jk332yd71lwvgdwsi8jh4jjmw5j63-cctools-binutils-darwin-wrapper/nix-support/setup-hook: fork: retry: Resource temporarily unavailable
/nix/store/ic9jk332yd71lwvgdwsi8jh4jjmw5j63-cctools-binutils-darwin-wrapper/nix-support/setup-hook: fork: Resource temporarily unavailable
builder for '/nix/store/4k30h32d55793g7p093vf8n987ny4vir-bat-0.8.0.drv' failed with exit code 254
error: build of '/nix/store/4k30h32d55793g7p093vf8n987ny4vir-bat-0.8.0.drv' failed
```
