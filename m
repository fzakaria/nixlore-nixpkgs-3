From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bitcoin: 0.15.1 -> 0.16.0
Date: Wed, 28 Feb 2018 15:38:52 +0000
Message-ID: <36121.c369278857@nixpkgs.nixlore.dev>
In-Reply-To: <36121@nixpkgs.nixlore.dev>
References: <36121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36121#issuecomment-369278857
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36121&attempt_id=706a48f7-8d98-4aa3-812d-bdea138b39a3)

Partial log (click to expand)
```
checking for exit in -lboost_filesystem... yes
checking whether the Boost::Program_Options library is available... yes
checking for exit in -lboost_program_options... yes
checking whether the Boost::Thread library is available... yes
checking for exit in -lboost_thread... yes
checking whether the Boost::Chrono library is available... yes
checking for exit in -lboost_chrono... yes
configure: error: hexdump is required for tests
builder for '/nix/store/w496gy6f7d7j366k4gnhd0jkcqlmq3sq-bitcoind-0.16.0.drv' failed with exit code 1
error: build of '/nix/store/w496gy6f7d7j366k4gnhd0jkcqlmq3sq-bitcoind-0.16.0.drv' failed
```
