From: "simonchatts" <simonchatts@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Elm 0.19.1
Date: Mon, 21 Oct 2019 16:14:00 +0000
Message-ID: <71538.c544589601@nixpkgs.nixlore.dev>
In-Reply-To: <71538@nixpkgs.nixlore.dev>
References: <71538@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71538#issuecomment-544589601
X-GitHub-Login: simonchatts
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@domenkozar Here you go:
```
.elm
└── 0.19.1
    ├── packages
    │   ├── avh4
    │   │   └── elm-color
    │   │       └── 1.0.0
    │   │           ├── LICENSE
    │   │           ├── README.md
    │   │           ├── artifacts.dat
    │   │           ├── docs.json
    │   │           ├── elm.json
    │   │           └── src
    │   │               └── Color.elm
    │   ├── elm
    │   │   ├── browser
    │   │   │   └── 1.0.1
    │   │   │       ├── LICENSE
    │   │   │       ├── README.md
    │   │   │       ├── artifacts.dat
    │   │   │       ├── docs.json
    │   │   │       ├── elm.json
    │   │   │       └── src
    │   │   │           ├── Browser
    │   │   │           │   ├── AnimationManager.elm
    │   │   │           │   ├── Dom.elm
    │   │   │           │   ├── Events.elm
    │   │   │           │   └── Navigation.elm
    │   │   │           ├── Browser.elm
    │   │   │           ├── Debugger
    │   │   │           │   ├── Expando.elm
    │   │   │           │   ├── History.elm
    │   │   │           │   ├── Main.elm
    │   │   │           │   ├── Metadata.elm
    │   │   │           │   ├── Overlay.elm
    │   │   │           │   └── Report.elm
    │   │   │           └── Elm
    │   │   │               └── Kernel
    │   │   │                   ├── Browser.js
    │   │   │                   ├── Browser.server.js
    │   │   │                   └── Debugger.js
... skip a few ...
    │   ├── lock
    │   └── registry.dat
    └── repl
        └── history
```
So `package` -> `packages` is maybe significant.
