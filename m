From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] firefoxPackages.tor-browser: 7.5.6 -> 8.0.2
Date: Fri, 19 Oct 2018 17:27:56 +0000
Message-ID: <48715.c431437778@nixpkgs.nixlore.dev>
In-Reply-To: <48715@nixpkgs.nixlore.dev>
References: <48715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48715#issuecomment-431437778
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48715&attempt_id=69923b89-8e96-4272-8d38-c853e66fd23e)

Attempted: firefoxPackages.tor-browser

Partial log (click to expand)
```
 0:07.07   File "/build/tor-browser/python/mozbuild/mozbuild/configure/__init__.py", line 1003, in wrapped
 0:07.07     return new_func(*args, **kwargs)
 0:07.07   File "/build/tor-browser/build/moz.configure/init.configure", line 580, in split_triplet
 0:07.08     cpu, manufacturer, os = triplet.split('-', 2)
 0:07.08 ValueError: need more than 2 values to unpack
 0:07.10 *** Fix above errors and then restart with\
 0:07.10                "/nix/store/fabhw7nzi5ij0ff3dljxnfnldgzrcqgv-gnumake-4.2.1/bin/make -f client.mk build"
 0:07.10 make: *** [client.mk:149: configure] Error 1
builder for '/nix/store/4im5z6m9wa9hyc3jr60w7cc18cp0a8i5-tor-browser-unwrapped-8.0.2.drv' failed with exit code 2
error: build of '/nix/store/4im5z6m9wa9hyc3jr60w7cc18cp0a8i5-tor-browser-unwrapped-8.0.2.drv' failed
```
