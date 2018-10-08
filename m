From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] arrow-cpp: 0.10.0 -> 0.11.0
Date: Mon, 08 Oct 2018 16:37:29 +0000
Message-ID: <48059.c427900970@nixpkgs.nixlore.dev>
In-Reply-To: <48059@nixpkgs.nixlore.dev>
References: <48059@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48059#issuecomment-427900970
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48059&attempt_id=f1be664e-9cd9-4104-b06c-45dd9cfb13e9)

Attempted: arrow-cpp, python2Packages.pyarrow, python3Packages.pyarrow

Partial log (click to expand)
```


-- Configuring incomplete, errors occurred!
See also "/build/apache-arrow-0.11.0/cpp/build/CMakeFiles/CMakeOutput.log".
See also "/build/apache-arrow-0.11.0/cpp/build/CMakeFiles/CMakeError.log".
builder for '/nix/store/3ib6x8ripgw2jf0s3ga4i03lpj40misk-arrow-cpp-0.11.0.drv' failed with exit code 1
cannot build derivation '/nix/store/lhbnpqkzc34r373y33jp1hji6d823izz-python3.6-pyarrow-0.11.0.drv': 1 dependencies couldn't be built
builder for '/nix/store/5sh2k1g40d70lgbp84bn1flb7bl15jiz-arrow-cpp-0.11.0.drv' failed with exit code 1
cannot build derivation '/nix/store/a5qvnk5xghgsrzc44w5nxyjh34p6v4mm-python2.7-pyarrow-0.11.0.drv': 1 dependencies couldn't be built
error: build of '/nix/store/5sh2k1g40d70lgbp84bn1flb7bl15jiz-arrow-cpp-0.11.0.drv', '/nix/store/a5qvnk5xghgsrzc44w5nxyjh34p6v4mm-python2.7-pyarrow-0.11.0.drv', '/nix/store/lhbnpqkzc34r373y33jp1hji6d823izz-python3.6-pyarrow-0.11.0.drv' failed
```
