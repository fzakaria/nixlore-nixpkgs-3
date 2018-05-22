From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] sqlite: 3.22.0 -> 3.23.1
Date: Tue, 22 May 2018 22:34:47 +0000
Message-ID: <40626.c391162120@nixpkgs.nixlore.dev>
In-Reply-To: <40626@nixpkgs.nixlore.dev>
References: <40626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40626#issuecomment-391162120
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40626&attempt_id=850a27e4-24d6-406c-b1ab-2a6d5b691d8f)

Attempted: sqlite

Partial log (click to expand)
```
cannot build derivation '/nix/store/gf87cms9jjalx166mb056n243v3qyzhf-hook.drv': 6 dependencies couldn't be built
cannot build derivation '/nix/store/k3q5gw4j1ialk3825i5g7vvv9ymsc7rl-ICU-osx-10.10.5.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/1csmh5bs9p7xxd4nz83ln736bva4n554-cctools-binutils-darwin.drv': 4 dependencies couldn't be built
cannot build derivation '/nix/store/hi0a47rqav5nrw9iyqx6ph7r3vqd9a8g-gnutar-1.30.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/wgxjr0iqids59nam08sirh4q7mrc7y6x-CF-osx-10.10.5.drv': 7 dependencies couldn't be built
cannot build derivation '/nix/store/2pkfghkavb42wjppxzamy0lkw839nqnl-cctools-binutils-darwin-wrapper.drv': 7 dependencies couldn't be built
cannot build derivation '/nix/store/p3a3ddiyc9cszlwxy5502kq521rvhga9-clang-wrapper-5.0.2.drv': 9 dependencies couldn't be built
cannot build derivation '/nix/store/9vk0cnhjm6lv0nghd7wwi673fwhicwri-stdenv-darwin.drv': 35 dependencies couldn't be built
cannot build derivation '/nix/store/919hzd71iv9nw4j8l7lgjd31ghwq7g3p-sqlite-3.23.1.drv': 3 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/919hzd71iv9nw4j8l7lgjd31ghwq7g3p-sqlite-3.23.1.drv' failed
```
