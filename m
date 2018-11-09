From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python36Packages.qtconsole: 4.4.1 -> 4.4.2
Date: Fri, 09 Nov 2018 01:01:36 +0000
Message-ID: <49963.c437212387@nixpkgs.nixlore.dev>
In-Reply-To: <49963@nixpkgs.nixlore.dev>
References: <49963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49963#issuecomment-437212387
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49963&attempt_id=308d1910-fb19-4187-bae7-d28947c72543)

Attempted: python36Packages.qtconsole

Partial log (click to expand)
```
  CMakeLists.txt:137 (include)


-- Configuring incomplete, errors occurred!
See also "/tmp/nix-build-qtwebkit-5.212-alpha-01-26-2018.drv-0/source/build/CMakeFiles/CMakeOutput.log".
See also "/tmp/nix-build-qtwebkit-5.212-alpha-01-26-2018.drv-0/source/build/CMakeFiles/CMakeError.log".
builder for '/nix/store/vyy4bhr3qvy2ydwksvz2kc8wm4m78ni4-qtwebkit-5.212-alpha-01-26-2018.drv' failed with exit code 1
cannot build derivation '/nix/store/pf617h0z25khrnxpklpgzj22rk688vfs-python3.6-PyQt-5.10.1.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/mjrfkdal3bpx08fi6bw0k8sxvyzdvf5p-python3.6-qtconsole-4.4.2.drv': 1 dependencies couldn't be built
error: build of '/nix/store/mjrfkdal3bpx08fi6bw0k8sxvyzdvf5p-python3.6-qtconsole-4.4.2.drv' failed
```
