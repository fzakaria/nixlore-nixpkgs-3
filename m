From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] osquery: 2.5.2 -> 3.2.2
Date: Sun, 22 Apr 2018 17:55:27 +0000
Message-ID: <39336.c383399827@nixpkgs.nixlore.dev>
In-Reply-To: <39336@nixpkgs.nixlore.dev>
References: <39336@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39336#issuecomment-383399827
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39336&attempt_id=415b962d-128e-469f-8561-91bf0bcdba74)

Attempted: osquery

Partial log (click to expand)
```
patching script interpreter paths in /nix/store/3n12pzp1znfsr07a7r8a9g9ywwqm160b-aws-sdk-cpp-1.4.33
checking for references to /build in /nix/store/3n12pzp1znfsr07a7r8a9g9ywwqm160b-aws-sdk-cpp-1.4.33...
shrinking RPATHs of ELF executables and libraries in /nix/store/ldc79lsmj10r3imijlddwdi2ks4gj4s7-aws-sdk-cpp-1.4.33-dev
patching script interpreter paths in /nix/store/ldc79lsmj10r3imijlddwdi2ks4gj4s7-aws-sdk-cpp-1.4.33-dev
checking for references to /build in /nix/store/ldc79lsmj10r3imijlddwdi2ks4gj4s7-aws-sdk-cpp-1.4.33-dev...
shrinking RPATHs of ELF executables and libraries in /nix/store/3jcnvd0va0xvh9fkzv433wyj9gfi93bn-aws-sdk-cpp-1.4.33-debug
patching script interpreter paths in /nix/store/3jcnvd0va0xvh9fkzv433wyj9gfi93bn-aws-sdk-cpp-1.4.33-debug
checking for references to /build in /nix/store/3jcnvd0va0xvh9fkzv433wyj9gfi93bn-aws-sdk-cpp-1.4.33-debug...
cannot build derivation '/nix/store/hbjqnqb230fhpc0js447z1ihxbvph4zg-osquery-3.2.2.drv': 1 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/hbjqnqb230fhpc0js447z1ihxbvph4zg-osquery-3.2.2.drv' failed
```
