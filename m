From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] firefoxPackages.tor-browser: 7.5.6 -> 8.0.2
Date: Fri, 19 Oct 2018 18:15:00 +0000
Message-ID: <48715.c431451997@nixpkgs.nixlore.dev>
In-Reply-To: <48715@nixpkgs.nixlore.dev>
References: <48715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48715#issuecomment-431451997
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48715&attempt_id=1d6c9d97-c498-4a97-932a-ca912f605370)

Attempted: firefoxPackages.tor-browser

Partial log (click to expand)
```
 0:13.95   File "/build/tor-browser/python/mozbuild/mozbuild/configure/__init__.py", line 1003, in wrapped
 0:13.95     return new_func(*args, **kwargs)
 0:13.95   File "/build/tor-browser/build/moz.configure/init.configure", line 580, in split_triplet
 0:13.95     cpu, manufacturer, os = triplet.split('-', 2)
 0:13.95 ValueError: need more than 2 values to unpack
 0:14.02 *** Fix above errors and then restart with\
 0:14.02                "/nix/store/xxs2zd4avrqlh7wid80sddss4ckdi7yj-gnumake-4.2.1/bin/make -f client.mk build"
 0:14.02 make: *** [client.mk:149: configure] Error 1
builder for '/nix/store/yp12hwrlwiwyyq3qsvwxlg6x6i058x84-tor-browser-unwrapped-8.0.2.drv' failed with exit code 2
error: build of '/nix/store/yp12hwrlwiwyyq3qsvwxlg6x6i058x84-tor-browser-unwrapped-8.0.2.drv' failed
```
