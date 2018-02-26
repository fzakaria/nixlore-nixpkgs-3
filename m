From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dlib: 19.8 -> 19.9
Date: Mon, 26 Feb 2018 04:24:56 +0000
Message-ID: <35617.c368386706@nixpkgs.nixlore.dev>
In-Reply-To: <35617@nixpkgs.nixlore.dev>
References: <35617@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35617#issuecomment-368386706
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35617&attempt_id=c601722b-0033-4818-bf96-e377da963d01)

Partial log (click to expand)
```
  dlib/CMakeLists.txt:752 (enable_cpp11_for_target)


-- Building a C++11 test project to see if your compiler supports C++11
-- C++11 activated.
-- Configuring incomplete, errors occurred!
See also "/tmp/nix-build-dlib-19.9.drv-0/source/build/CMakeFiles/CMakeOutput.log".
See also "/tmp/nix-build-dlib-19.9.drv-0/source/build/CMakeFiles/CMakeError.log".
builder for '/nix/store/3937g7r6dxjs4912pdqy8vsj3jiva2yf-dlib-19.9.drv' failed with exit code 1
error: build of '/nix/store/3937g7r6dxjs4912pdqy8vsj3jiva2yf-dlib-19.9.drv' failed
```
