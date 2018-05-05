From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] way-cooler: renaming commands is not needed anymore
Date: Sat, 05 May 2018 05:09:47 +0000
Message-ID: <39983.c386779997@nixpkgs.nixlore.dev>
In-Reply-To: <39983@nixpkgs.nixlore.dev>
References: <39983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39983#issuecomment-386779997
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39983&attempt_id=eb9c4192-ebb1-4407-b23b-461e71265bd5)

Attempted: way-cooler

Partial log (click to expand)
```
    |             ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ expected u8, found i8
    |
    = note: expected type `*const u8`
               found type `*const i8`

error: aborting due to previous error

builder for '/nix/store/06j5q5rshfwskif8vvy027ihhdyvbz5x-rust_way-cooler-0.8.0.drv' failed with exit code 101
cannot build derivation '/nix/store/6jv88rg4j1y1if3cy3rppb3yx5p6445y-way-cooler-with-extensions-0.8.0.drv': 1 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/6jv88rg4j1y1if3cy3rppb3yx5p6445y-way-cooler-with-extensions-0.8.0.drv' failed
```
