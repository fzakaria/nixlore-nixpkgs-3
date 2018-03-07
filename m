From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] guile: Fix cross more, including 1.8
Date: Wed, 07 Mar 2018 00:50:18 +0000
Message-ID: <36399.c370982966@nixpkgs.nixlore.dev>
In-Reply-To: <36399@nixpkgs.nixlore.dev>
References: <36399@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36399#issuecomment-370982966
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36399&attempt_id=a35528cc-780e-4f75-8905-4a27ae2f357b)

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/y4dlq7s8q2kdsg56b8nncfiv5dnx5435-guile-2.2.3-dev
strip is /nix/store/3l67pallq6xda4rgygnpaj8rhcqvzh6d-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/y4dlq7s8q2kdsg56b8nncfiv5dnx5435-guile-2.2.3-dev/lib
patching script interpreter paths in /nix/store/y4dlq7s8q2kdsg56b8nncfiv5dnx5435-guile-2.2.3-dev
checking for references to /build in /nix/store/y4dlq7s8q2kdsg56b8nncfiv5dnx5435-guile-2.2.3-dev...
shrinking RPATHs of ELF executables and libraries in /nix/store/qcf5k6mfqjr3ll8d3z7nb7cfpyrwfq6g-guile-2.2.3-info
strip is /nix/store/3l67pallq6xda4rgygnpaj8rhcqvzh6d-binutils-2.28.1/bin/strip
patching script interpreter paths in /nix/store/qcf5k6mfqjr3ll8d3z7nb7cfpyrwfq6g-guile-2.2.3-info
checking for references to /build in /nix/store/qcf5k6mfqjr3ll8d3z7nb7cfpyrwfq6g-guile-2.2.3-info...
/nix/store/7621rzhqnc3qi88438jawacqbhrycp9j-guile-2.2.3
```
