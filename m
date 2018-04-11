From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] grpc: 1.10.0 -> 1.10.1
Date: Wed, 11 Apr 2018 06:39:43 +0000
Message-ID: <38728.c380344090@nixpkgs.nixlore.dev>
In-Reply-To: <38728@nixpkgs.nixlore.dev>
References: <38728@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38728#issuecomment-380344090
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38728&attempt_id=0c0e702b-17e9-464d-bdf1-fc4769ed6ae7)

Attempted: grpc

Partial log (click to expand)
```
unpacking sources
unpacking source archive /nix/store/ggpqmwsx4cd81yshk3zrhr9ddik1nffs-v1.10.1.tar.gz
source root is grpc-1.10.1
setting SOURCE_DATE_EPOCH to timestamp 1522949461 of file grpc-1.10.1/vsprojects/vcxproj/test/grpc_channel_stack_builder_test/grpc_channel_stack_builder_test.vcxproj.filters
patching sources
configuring
fixing cmake files...
mkdir: cannot create directory 'build': File exists
builder for '/nix/store/pndwpkdnihjwlpzsrqnl1vaicg66bw1d-grpc-1.10.1.drv' failed with exit code 1
[31;1merror:[0m build of '/nix/store/pndwpkdnihjwlpzsrqnl1vaicg66bw1d-grpc-1.10.1.drv' failed
```
