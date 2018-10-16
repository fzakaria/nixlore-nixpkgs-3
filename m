From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] flatbuffers: 1.8.0 -> 1.10.0
Date: Tue, 16 Oct 2018 06:07:45 +0000
Message-ID: <48521.c430112594@nixpkgs.nixlore.dev>
In-Reply-To: <48521@nixpkgs.nixlore.dev>
References: <48521@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48521#issuecomment-430112594
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48521&attempt_id=2e0d544e-1ca5-4d9a-9c5e-a9ac4f814123)

Attempted: flatbuffers

Partial log (click to expand)
```
building '/nix/store/42zfrxciis3b77asp43fpi0w94z743qp-flatbuffers-1.10.0.drv'...
unpacking sources
unpacking source archive /nix/store/qp8yjp2ls2ybjvrxy6mncr0nhji2fni8-source
source root is source
patching sources
configuring
fixing cmake files...
mkdir: cannot create directory 'build': File exists
builder for '/nix/store/42zfrxciis3b77asp43fpi0w94z743qp-flatbuffers-1.10.0.drv' failed with exit code 1
error: build of '/nix/store/42zfrxciis3b77asp43fpi0w94z743qp-flatbuffers-1.10.0.drv' failed
```
