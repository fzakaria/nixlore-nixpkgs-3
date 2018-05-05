From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nano-wallet: init at 12.1
Date: Sat, 05 May 2018 12:06:27 +0000
Message-ID: <39295.c386800962@nixpkgs.nixlore.dev>
In-Reply-To: <39295@nixpkgs.nixlore.dev>
References: <39295@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39295#issuecomment-386800962
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39295&attempt_id=795b0635-9651-4da4-8f7a-9439feddc711)

Attempted: nano-wallet

Partial log (click to expand)
```

CMake Error at CMakeLists.txt:456 (file):
  file COPY cannot find
  "/nix/store/1gxrz5f25g28pi75hlzax796wysb4wck-qtbase-5.10.1-dev/lib/cmake/Qt5/../../../plugins/platforms/libqcocoa.dylib".


-- Configuring incomplete, errors occurred!
See also "/tmp/nix-build-nano-wallet-12.1.drv-0/source/build/CMakeFiles/CMakeOutput.log".
builder for '/nix/store/vzsdc4k6cij3xc2xk6m10440xk1nc0b5-nano-wallet-12.1.drv' failed with exit code 1
error: build of '/nix/store/vzsdc4k6cij3xc2xk6m10440xk1nc0b5-nano-wallet-12.1.drv' failed
```
