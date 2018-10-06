From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gdal: add libxml2 to build
Date: Sat, 06 Oct 2018 18:15:17 +0000
Message-ID: <47972.c427595285@nixpkgs.nixlore.dev>
In-Reply-To: <47972@nixpkgs.nixlore.dev>
References: <47972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47972#issuecomment-427595285
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Timed out, unknown build status on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47972&attempt_id=1b1a54ba-143f-43ca-b077-70beb4213f84)

Attempted: gdal

Partial log (click to expand)
```
               ^
               nullptr
extensions/gnm_wrap.cpp:4685:17: warning: zero as null pointer constant [-Wzero-as-null-pointer-constant]
  void *argp3 = 0 ;
                ^
                nullptr
extensions/gnm_wrap.cpp:4689:21: warning: zero as null pointer constant [-Wzero-as-null-pointer-constant]
  PyObject * obj0 = 0 ;
building of '/nix/store/0r66fji5gwv5y76p85v1mddszkjyrr7z-gdal-2.3.2.drv' timed out after 1800 seconds
error: build of '/nix/store/0r66fji5gwv5y76p85v1mddszkjyrr7z-gdal-2.3.2.drv' failed
```
