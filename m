From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] arrow-cpp: 0.10.0 -> 0.11.0
Date: Mon, 08 Oct 2018 16:27:55 +0000
Message-ID: <48059.c427898147@nixpkgs.nixlore.dev>
In-Reply-To: <48059@nixpkgs.nixlore.dev>
References: <48059@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48059#issuecomment-427898147
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48059&attempt_id=0c09712c-c807-489e-8c30-d53272d5fae0)

Attempted: arrow-cpp, python2Packages.pyarrow, python3Packages.pyarrow

Partial log (click to expand)
```

    /build/apache-arrow-0.11.0/cpp/build/glog_ep-prefix/src/glog_ep-stamp/glog_ep-download-*.log


make[2]: *** [CMakeFiles/glog_ep.dir/build.make:90: glog_ep-prefix/src/glog_ep-stamp/glog_ep-download] Error 1
make[1]: *** [CMakeFiles/Makefile2:137: CMakeFiles/glog_ep.dir/all] Error 2
make: *** [Makefile:141: all] Error 2
builder for '/nix/store/zjw00cfcxak2xrjcfhl8hdk70mk2nnb5-arrow-cpp-0.11.0.drv' failed with exit code 2
cannot build derivation '/nix/store/1sbfscsgvdn3jvi3kv793v7v5amii24c-python3.6-pyarrow-0.11.0.drv': 1 dependencies couldn't be built
error: build of '/nix/store/1sbfscsgvdn3jvi3kv793v7v5amii24c-python3.6-pyarrow-0.11.0.drv', '/nix/store/ljihk3w53sq74192fwrjnfmrymplnr53-arrow-cpp-0.11.0.drv', '/nix/store/x0smxr71kx1fg47i3zvs46ndhpq7mixp-python2.7-pyarrow-0.11.0.drv' failed
```
