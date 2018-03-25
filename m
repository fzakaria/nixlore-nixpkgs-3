From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mpv: Add openal support
Date: Sun, 25 Mar 2018 09:28:24 +0000
Message-ID: <37745.c375956917@nixpkgs.nixlore.dev>
In-Reply-To: <37745@nixpkgs.nixlore.dev>
References: <37745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37745#issuecomment-375956917
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37745&attempt_id=79d97379-516d-4e09-afad-6b2b8fc304a4)

Attempted: mpv

Partial log (click to expand)
```
AudioGetHostClockMinimumTimeDelta()                                                                 __OSX_AVAILABLE_STARTING(__MAC_10_0, __IPHONE_2_0);
                                 ^
                                  void
17 warnings generated.

Waf: Leaving directory `/private/tmp/nix-build-mpv-0.27.2.drv-0/source/build'
Build failed
 -> task in 'mpv' failed with exit status 1 (run with -v to display more information)
builder for '/nix/store/8bn6war5bnb3lxhnjawdz46qnm9rkvxr-mpv-0.27.2.drv' failed with exit code 1
[31;1merror:[0m build of '/nix/store/8bn6war5bnb3lxhnjawdz46qnm9rkvxr-mpv-0.27.2.drv' failed
```
