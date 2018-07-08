From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python.pkgs.vobject: 0.9.5 -> 0.9.6
Date: Sun, 08 Jul 2018 11:17:45 +0000
Message-ID: <43201.c403280506@nixpkgs.nixlore.dev>
In-Reply-To: <43201@nixpkgs.nixlore.dev>
References: <43201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43201#issuecomment-403280506
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43201&attempt_id=6949624c-0293-464d-8e15-3cff165b6ada)

Attempted: papis, radicale

Partial log (click to expand)
```
wrapping `/nix/store/g0sfbfciab5b7f7imagc10r8ig5hd63v-python3.6-vobject-0.9.6/bin/change_tz'...
running install tests
.............vobject.base ERROR Skipped line 6, message: At line 6: Failed to parse line: X-BAD/SLASH:TRUE
........s.................
----------------------------------------------------------------------
Ran 39 tests in 9.771s

OK (skipped=1)
cannot build derivation '/nix/store/lrnvfpq1r7ai86khzx786g0drvlzcf7l-papis-0.6.drv': 7 dependencies couldn't be built
error: build of '/nix/store/1vm0ncvgr7nx97np8ayns5mncc9y47m0-radicale-2.1.9.drv', '/nix/store/lrnvfpq1r7ai86khzx786g0drvlzcf7l-papis-0.6.drv' failed
```
