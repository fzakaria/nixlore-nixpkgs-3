From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] audacity: 2.2.2 -> 2.3.0
Date: Tue, 09 Oct 2018 09:11:18 +0000
Message-ID: <47827.c428119176@nixpkgs.nixlore.dev>
In-Reply-To: <47827@nixpkgs.nixlore.dev>
References: <47827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47827#issuecomment-428119176
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47827&attempt_id=0b97d489-1e34-4ab2-855b-b73e9bc41884)

Attempted: audacity

Partial log (click to expand)
```
checking how to run the C++ preprocessor... g++ -E
checking for C++ compiler vendor... gnu
checking for lrint... yes
checking for lrintf... yes
gnu XXX
checking whether C++ compiler accepts -msse... no
configure: error: Need a version of gcc with -msse
configure: error: ./configure failed for lib-src/sbsms
builder for '/nix/store/dl7l70b8w8mlrrsgzibzdyqynq0h2nhh-audacity-2.3.0.drv' failed with exit code 1
error: build of '/nix/store/dl7l70b8w8mlrrsgzibzdyqynq0h2nhh-audacity-2.3.0.drv' failed
```
