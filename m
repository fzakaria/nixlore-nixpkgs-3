From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rstudio: fix build to use compatible boost version
Date: Sun, 24 Jun 2018 17:53:25 +0000
Message-ID: <42383.c399774623@nixpkgs.nixlore.dev>
In-Reply-To: <42383@nixpkgs.nixlore.dev>
References: <42383@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42383#issuecomment-399774623
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42383&attempt_id=0640bb96-f6c4-4c15-9032-f59a4a555cdf)

Attempted: rstudio

Partial log (click to expand)
```

CMake Error at src/cpp/desktop/CMakeLists.txt:328 (qt5_use_modules):
  Unknown CMake command "qt5_use_modules".


-- Configuring incomplete, errors occurred!
See also "/build/source/build/CMakeFiles/CMakeOutput.log".
See also "/build/source/build/CMakeFiles/CMakeError.log".
builder for '/nix/store/vl95nlnlcwb8q813i4gcci87g7xyig52-RStudio-1.1.442.drv' failed with exit code 1
error: build of '/nix/store/vl95nlnlcwb8q813i4gcci87g7xyig52-RStudio-1.1.442.drv' failed
```
