From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flatbuffers: 1.8.0 -> 1.9.0
Date: Wed, 11 Apr 2018 07:22:01 +0000
Message-ID: <38731.c380353429@nixpkgs.nixlore.dev>
In-Reply-To: <38731@nixpkgs.nixlore.dev>
References: <38731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38731#issuecomment-380353429
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38731&attempt_id=bd217fa2-3d2c-4aa5-9974-fc9949bebcec)

Attempted: flatbuffers

Partial log (click to expand)
```
building '/nix/store/5759fisdrfhhj5igdz6x43b4i8zlvdd9-flatbuffers-1.9.0.drv'...
unpacking sources
unpacking source archive /nix/store/6j0zr211ifzzn8is3b0nvpbiagfqrfdk-source
source root is source
patching sources
configuring
fixing cmake files...
mkdir: cannot create directory 'build': File exists
builder for '/nix/store/5759fisdrfhhj5igdz6x43b4i8zlvdd9-flatbuffers-1.9.0.drv' failed with exit code 1
[31;1merror:[0m build of '/nix/store/5759fisdrfhhj5igdz6x43b4i8zlvdd9-flatbuffers-1.9.0.drv' failed
```
