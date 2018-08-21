From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Elm 0.19
Date: Tue, 21 Aug 2018 22:28:25 +0000
Message-ID: <45448.c414842138@nixpkgs.nixlore.dev>
In-Reply-To: <45448@nixpkgs.nixlore.dev>
References: <45448@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45448#issuecomment-414842138
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45448&attempt_id=ff66492b-bc65-4c24-a00b-0039ae316c25)

Attempted: elmPackages.elm

Partial log (click to expand)
```
    • In the untyped splice: $(bsToExp =<< runIO Build.compile)
   |
92 |   $(bsToExp =<< runIO Build.compile)
   |   ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
[162 of 167] Compiling Bump             ( ui/terminal/src/Bump.hs, dist/build/elm/elm-tmp/Bump.o )
[163 of 167] Compiling Develop.Generate.Index ( ui/terminal/src/Develop/Generate/Index.hs, dist/build/elm/elm-tmp/Develop/Generate/Index.o )
[165 of 167] Compiling Elm.Install      ( builder/src/Elm/Install.hs, dist/build/elm/elm-tmp/Elm/Install.o )
[166 of 167] Compiling Install          ( ui/terminal/src/Install.hs, dist/build/elm/elm-tmp/Install.o )
builder for '/nix/store/qfg1hml681nziw7i3wlz6q8yzh6gnxh5-elm-0.19.0.drv' failed with exit code 1
error: build of '/nix/store/qfg1hml681nziw7i3wlz6q8yzh6gnxh5-elm-0.19.0.drv' failed
```
