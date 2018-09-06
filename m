From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] habitat: 0.32.2 -> 0.62.0
Date: Thu, 06 Sep 2018 11:18:37 +0000
Message-ID: <46138.c419057882@nixpkgs.nixlore.dev>
In-Reply-To: <46138@nixpkgs.nixlore.dev>
References: <46138@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46138#issuecomment-419057882
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46138&attempt_id=9a68b8dd-bcef-483d-93b8-0dcc48c2dd78)

Attempted: habitat

Partial log (click to expand)
```
          clang-5.0: error: linker command failed with exit code 1 (use -v to see invocation)


error: aborting due to previous error

error: Could not compile `hab`.

To learn more, run the command again with --verbose.
builder for '/nix/store/01gxpa53wwck33h1pwmpnj508441jc1r-habitat-0.62.0.drv' failed with exit code 101
error: build of '/nix/store/01gxpa53wwck33h1pwmpnj508441jc1r-habitat-0.62.0.drv' failed
```
