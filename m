From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] thin-provisioning-tools: 0.6.3 -> 0.7.5
Date: Wed, 28 Feb 2018 18:40:52 +0000
Message-ID: <36055.c369339430@nixpkgs.nixlore.dev>
In-Reply-To: <36055@nixpkgs.nixlore.dev>
References: <36055@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36055#issuecomment-369339430
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36055&attempt_id=88713c51-00c4-4cb7-a63c-08ee781d3ddf)

Partial log (click to expand)
```
    [CXX] persistent-data/transaction_manager.cc
    [DEP] persistent-data/transaction_manager.cc
    [CXX] persistent-data/validators.cc
    [DEP] persistent-data/validators.cc
    [CXX] thin-provisioning/commands.cc
    [DEP] thin-provisioning/commands.cc
    [CXX] thin-provisioning/cache_stream.cc
    [DEP] thin-provisioning/cache_stream.cc
building of '/nix/store/8wj0b6i2wfdwwr6frw1qaqhlwz188gxn-thin-provisioning-tools-0.7.5.drv' timed out after 3600 seconds
[31;1merror:[0m build of '/nix/store/8wj0b6i2wfdwwr6frw1qaqhlwz188gxn-thin-provisioning-tools-0.7.5.drv' failed
```
