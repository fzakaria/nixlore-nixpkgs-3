From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lxqt.lxqt-build-tools: 0.4.0 -> 0.5.0
Date: Thu, 24 May 2018 21:56:01 +0000
Message-ID: <41058.c391878569@nixpkgs.nixlore.dev>
In-Reply-To: <41058@nixpkgs.nixlore.dev>
References: <41058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41058#issuecomment-391878569
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41058&attempt_id=222ce140-3fcf-4f00-ac56-6f024dcc46b5)

Attempted: lxqt.lxqt-build-tools

Partial log (click to expand)
```
  A required package was not found
Call Stack (most recent call first):
  /nix/store/vls1l9ix1a3fd059dn5qpq54hwzq61wq-cmake-3.10.2/share/cmake-3.10/Modules/FindPkgConfig.cmake:593 (_pkg_check_modules_internal)
  CMakeLists.txt:17 (pkg_check_modules)


-- Configuring incomplete, errors occurred!
See also "/tmp/nix-build-lxqt-build-tools-0.5.0.drv-0/source/build/CMakeFiles/CMakeOutput.log".
builder for '/nix/store/8cb22xsim5xqy38wcv3f2mq5r7b3rfnh-lxqt-build-tools-0.5.0.drv' failed with exit code 1
[31;1merror:[0m build of '/nix/store/8cb22xsim5xqy38wcv3f2mq5r7b3rfnh-lxqt-build-tools-0.5.0.drv' failed
```
