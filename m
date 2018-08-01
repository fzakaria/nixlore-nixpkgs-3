From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Lightgbm
Date: Wed, 01 Aug 2018 19:02:00 +0000
Message-ID: <31954.c409686306@nixpkgs.nixlore.dev>
In-Reply-To: <31954@nixpkgs.nixlore.dev>
References: <31954@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31954#issuecomment-409686306
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.31954&attempt_id=af82bfc4-65e1-4025-ba73-59f4535f2256)

Attempted: python36Packages.lightgbm, python27Packages.lightgbm

Partial log (click to expand)
```
    cmd_obj.run()
  File "setup.py", line 162, in run
    compile_cpp(use_mingw=self.mingw, use_gpu=self.gpu)
  File "setup.py", line 128, in compile_cpp
    silent_call(cmake_cmd, raise_error=True, error_msg='Please install CMake first')
  File "setup.py", line 73, in silent_call
    raise Exception(error_msg)
Exception: Please install CMake first
builder for '/nix/store/7zdfs7zy4mjvgarw5vrd4rx1vak3zv8l-python3.6-lightgbm-2.0.10.drv' failed with exit code 1
error: build of '/nix/store/7zdfs7zy4mjvgarw5vrd4rx1vak3zv8l-python3.6-lightgbm-2.0.10.drv', '/nix/store/j99jvk1xv5whd5i2w32p03185gadwxky-python2.7-lightgbm-2.0.10.drv' failed
```
