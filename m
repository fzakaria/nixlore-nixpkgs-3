From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] geoclue2: 2.4.7 -> 2.4.8
Date: Tue, 17 Apr 2018 14:31:35 +0000
Message-ID: <39051.c382014217@nixpkgs.nixlore.dev>
In-Reply-To: <39051@nixpkgs.nixlore.dev>
References: <39051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39051#issuecomment-382014217
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39051&attempt_id=3fae48cc-2901-4c37-8bf3-ef12df5f2102)

Attempted: geoclue2

Partial log (click to expand)
```
cannot build derivation '/nix/store/2lf0a6qgr6xvggrjzqpkah5f38wg3ch8-libgsf-1.14.42.drv': 4 dependencies couldn't be built
cannot build derivation '/nix/store/2rkz8zpgxwf0xyghbwcqiaxn7mvnl1ir-gtk+3-3.22.29.drv': 18 dependencies couldn't be built
cannot build derivation '/nix/store/j6131vr316m46k983i3vd87cvvj4zzj4-vala-0.38.4.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/fsllh8ymk1b6f81pwfsx4xw6zvi7giz8-vala-0.40.0.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/hgh7ypj78w78hz353nvkz46c870hm5gz-dconf-0.28.0.drv': 8 dependencies couldn't be built
cannot build derivation '/nix/store/g4h2qnyhikqkldj29d52p7bikqsph68c-librsvg-2.42.3.drv': 12 dependencies couldn't be built
cannot build derivation '/nix/store/ijfb3kqwqvh09zkdnnn39ldbnfkcr6rg-libsoup-2.62.0.drv': 5 dependencies couldn't be built
cannot build derivation '/nix/store/5gkbrfpjcddx6fczdsl4z43lr46s8lkp-hook.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/x5c58xls3q2jwhszfan323n1nzxiz0xf-geoclue-2.4.8.drv': 9 dependencies couldn't be built
error: build of '/nix/store/x5c58xls3q2jwhszfan323n1nzxiz0xf-geoclue-2.4.8.drv' failed
```
