From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] arrow-cpp: 0.10.0 -> 0.11.0
Date: Mon, 08 Oct 2018 16:36:35 +0000
Message-ID: <48059.c427900686@nixpkgs.nixlore.dev>
In-Reply-To: <48059@nixpkgs.nixlore.dev>
References: <48059@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48059#issuecomment-427900686
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48059&attempt_id=846ef1b1-6319-4166-87fb-a28e03971dc4)

Attempted: arrow-cpp, python2Packages.pyarrow, python3Packages.pyarrow

Partial log (click to expand)
```

-- Configuring incomplete, errors occurred!
See also "/tmp/nix-build-arrow-cpp-0.11.0.drv-1/apache-arrow-0.11.0/cpp/build/CMakeFiles/CMakeOutput.log".
-- Configuring incomplete, errors occurred!
See also "/tmp/nix-build-arrow-cpp-0.11.0.drv-0/apache-arrow-0.11.0/cpp/build/CMakeFiles/CMakeOutput.log".
builder for '/nix/store/iqs2vj5phis5c9iaar5piyq307hldylb-arrow-cpp-0.11.0.drv' failed with exit code 1
cannot build derivation '/nix/store/1rx63wmbrdd77bxkzh22p4i1x4m40kdj-python2.7-pyarrow-0.11.0.drv': 1 dependencies couldn't be built
builder for '/nix/store/c6j60svjlrf8i0vs9h7pahhlxzl4gkxf-arrow-cpp-0.11.0.drv' failed with exit code 1
cannot build derivation '/nix/store/1z4c28gm4vpqd39nydjl9cacz0rdlf8g-python3.6-pyarrow-0.11.0.drv': 1 dependencies couldn't be built
error: build of '/nix/store/1rx63wmbrdd77bxkzh22p4i1x4m40kdj-python2.7-pyarrow-0.11.0.drv', '/nix/store/1z4c28gm4vpqd39nydjl9cacz0rdlf8g-python3.6-pyarrow-0.11.0.drv', '/nix/store/iqs2vj5phis5c9iaar5piyq307hldylb-arrow-cpp-0.11.0.drv' failed
```
