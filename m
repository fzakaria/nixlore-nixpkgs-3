From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Add setup-hooks for scons and waf
Date: Tue, 13 Nov 2018 04:17:49 +0000
Message-ID: <50293.c438130226@nixpkgs.nixlore.dev>
In-Reply-To: <50293@nixpkgs.nixlore.dev>
References: <50293@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50293#issuecomment-438130226
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Timed out, unknown build status on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50293&attempt_id=371d13f8-e8c4-4085-84eb-22ee3c639e66)

Attempted: btanks, gpsd, mongodb, scons, swift-im, swiften, wafHook, wxmupen64plus

Partial log (click to expand)
```
  GEN Documentation/SwiftenDevelopersGuide/Examples/EchoBot/EchoBot2.cpp.xml
  CXX Documentation/SwiftenDevelopersGuide/Examples/EchoBot/EchoBot3.o
  LINK Documentation/SwiftenDevelopersGuide/Examples/EchoBot/EchoBot3
  GEN Documentation/SwiftenDevelopersGuide/Examples/EchoBot/EchoBot3.cpp.xml
  CXX Documentation/SwiftenDevelopersGuide/Examples/EchoBot/EchoBot4.o
  LINK Documentation/SwiftenDevelopersGuide/Examples/EchoBot/EchoBot4
  GEN Documentation/SwiftenDevelopersGuide/Examples/EchoBot/EchoBot4.cpp.xml
  CXX Documentation/SwiftenDevelopersGuide/Examples/EchoBot/EchoBot5.o
building of '/nix/store/9c7wyqnv0a9vgv3rhc2ndvyr9pjig78b-swift-im-4.0.2.drv' timed out after 3600 seconds
error: build of '/nix/store/08lbjgyp1dw92y1nmg72sygbvbrn394l-wxmupen64plus-0.3.drv', '/nix/store/64vfm5537g14zrgjfhchbl17f7qix7yl-mongodb-3.4.10.drv', '/nix/store/72x6s01wi94nfqimj7nqhj49j6yf19jk-swiften-4.0.2.drv', '/nix/store/9c7wyqnv0a9vgv3rhc2ndvyr9pjig78b-swift-im-4.0.2.drv' failed
```
