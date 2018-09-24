From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] uftrace: init at 0.9
Date: Mon, 24 Sep 2018 21:15:36 +0000
Message-ID: <47117.c424127713@nixpkgs.nixlore.dev>
In-Reply-To: <47117@nixpkgs.nixlore.dev>
References: <47117@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47117#issuecomment-424127713
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47117&attempt_id=dbf8c855-d8f0-40a7-90e9-ff449b372e06)

Attempted: uftrace

Partial log (click to expand)
```
building '/nix/store/1gsqyl0pm60vv99274kb8yrmn12lfprw-uftrace-0.9.drv'...
unpacking sources
unpacking source archive /nix/store/qkc62m7k3kgsbnhwd7y6yw0r6hhr8k3l-source
source root is source
patching sources
configuring
configure flags: --prefix=/nix/store/36mnb4pg7d5bc8f529y4q62chadxy2la-uftrace-0.9
/nix/store/5bsvmylxg5m8m4q5dxy8wiz81g1vgvsy-stdenv-linux/setup: ./configure: /usr/bin/env: bad interpreter: No such file or directory
builder for '/nix/store/1gsqyl0pm60vv99274kb8yrmn12lfprw-uftrace-0.9.drv' failed with exit code 126
error: build of '/nix/store/1gsqyl0pm60vv99274kb8yrmn12lfprw-uftrace-0.9.drv' failed
```
