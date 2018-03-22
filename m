From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dlib: 19.9 -> 19.10
Date: Thu, 22 Mar 2018 15:23:21 +0000
Message-ID: <37627.c375346185@nixpkgs.nixlore.dev>
In-Reply-To: <37627@nixpkgs.nixlore.dev>
References: <37627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37627#issuecomment-375346185
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37627&attempt_id=a34af22b-e22e-4bbc-8c32-7d9a752e8b46)

Attempted: dlib

Partial log (click to expand)
```
  dlib/CMakeLists.txt:770 (enable_cpp11_for_target)


-- Building a C++11 test project to see if your compiler supports C++11
-- C++11 activated.
-- Configuring incomplete, errors occurred!
See also "/tmp/nix-build-dlib-19.10.drv-0/source/build/CMakeFiles/CMakeOutput.log".
See also "/tmp/nix-build-dlib-19.10.drv-0/source/build/CMakeFiles/CMakeError.log".
builder for '/nix/store/zifjdxj6lbphpwk05vvzbif83mxl5xgf-dlib-19.10.drv' failed with exit code 1
[31;1merror:[0m build of '/nix/store/zifjdxj6lbphpwk05vvzbif83mxl5xgf-dlib-19.10.drv' failed
```
