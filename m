From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python.pkgs.pythonix: 0.1.0 -> 0.1.1
Date: Fri, 15 Jun 2018 13:49:41 +0000
Message-ID: <42065.c397625862@nixpkgs.nixlore.dev>
In-Reply-To: <42065@nixpkgs.nixlore.dev>
References: <42065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42065#issuecomment-397625862
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42065&attempt_id=9ffc5b2a-91d1-4121-8e13-dd15c63530d8)

Attempted: python3.pkgs.pythonix

Partial log (click to expand)
```
running test tests/fetchMercurial.sh... [SKIP]
running test tests/signing.sh... [PASS]
running test tests/run.sh... [PASS]
running test tests/brotli.sh... [PASS]
running test tests/pure-eval.sh... [PASS]
running test tests/check.sh... [PASS]
running test tests/plugins.sh... [PASS]
All tests succeeded
cannot build derivation '/nix/store/hw8gyp0lv2991zfz007ybailj4ibxbdm-pythonix-0.1.3.drv': 1 dependencies couldn't be built
error: build of '/nix/store/hw8gyp0lv2991zfz007ybailj4ibxbdm-pythonix-0.1.3.drv' failed
```
