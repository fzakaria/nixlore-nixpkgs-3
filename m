From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flameshot: 0.5.0 -> 0.5.1
Date: Sun, 04 Mar 2018 04:14:34 +0000
Message-ID: <36271.c370200747@nixpkgs.nixlore.dev>
In-Reply-To: <36271@nixpkgs.nixlore.dev>
References: <36271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36271#issuecomment-370200747
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36271&attempt_id=023f96e0-caa0-497a-84e6-9e24d399d084)

Partial log (click to expand)
```
        QDBusConnection sessionBus = QDBusConnection::sessionBus();
                                     ^
src/main.cpp:251:35: error: use of undeclared identifier 'sessionBus'
        utils.checkDBusConnection(sessionBus);
                                  ^
fatal error: too many errors emitted, stopping now [-ferror-limit=]
5 warnings and 20 errors generated.
make: *** [Makefile:1378: main.o] Error 1
builder for '/nix/store/5lgnbki85k8rpncp95qbiz44b3fas7qa-flameshot-0.5.1.drv' failed with exit code 2
error: build of '/nix/store/5lgnbki85k8rpncp95qbiz44b3fas7qa-flameshot-0.5.1.drv' failed
```
