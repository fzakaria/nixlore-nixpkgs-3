From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rhash: 1.3.3 -> 2018-02-05
Date: Mon, 05 Feb 2018 15:06:26 +0000
Message-ID: <34627.c363111686@nixpkgs.nixlore.dev>
In-Reply-To: <34627@nixpkgs.nixlore.dev>
References: <34627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34627#issuecomment-363111686
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.gsc.io/?key=nixos/nixpkgs.34627&attempt_id=4b032cd6-4d9e-4d66-a660-4a3c2e8d3ed8)

Partial log (click to expand)
```
-- Installing: /nix/store/il04smvjvbggy3qww7lwwz4hdhqkjah1-cmake-3.10.2/share/cmake-3.10/completions/cmake
-- Installing: /nix/store/il04smvjvbggy3qww7lwwz4hdhqkjah1-cmake-3.10.2/share/cmake-3.10/completions/cpack
-- Installing: /nix/store/il04smvjvbggy3qww7lwwz4hdhqkjah1-cmake-3.10.2/share/cmake-3.10/completions/ctest
post-installation fixup
strip is /nix/store/5a88zk3jgimdmzg8rfhvm93kxib3njf9-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/il04smvjvbggy3qww7lwwz4hdhqkjah1-cmake-3.10.2/bin
patching script interpreter paths in /nix/store/il04smvjvbggy3qww7lwwz4hdhqkjah1-cmake-3.10.2
/nix/store/il04smvjvbggy3qww7lwwz4hdhqkjah1-cmake-3.10.2/share/cmake-3.10/Modules/CPack.STGZ_Header.sh.in: interpreter directive changed from "/bin/sh" to "/nix/store/s8mff1kmnc63b21ybdid2ni0fw7mzy7r-bash-4.4-p12/bin/sh"
/nix/store/il04smvjvbggy3qww7lwwz4hdhqkjah1-cmake-3.10.2/share/cmake-3.10/Modules/Squish4RunTestCase.sh: interpreter directive changed from "/bin/sh" to "/nix/store/s8mff1kmnc63b21ybdid2ni0fw7mzy7r-bash-4.4-p12/bin/sh"
/nix/store/il04smvjvbggy3qww7lwwz4hdhqkjah1-cmake-3.10.2/share/cmake-3.10/Modules/SquishRunTestCase.sh: interpreter directive changed from "/bin/sh" to "/nix/store/s8mff1kmnc63b21ybdid2ni0fw7mzy7r-bash-4.4-p12/bin/sh"
```
