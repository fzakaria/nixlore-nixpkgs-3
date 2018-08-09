From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] phrasendrescher: 1.0 -> 1.2.2b
Date: Thu, 09 Aug 2018 03:23:13 +0000
Message-ID: <36661.c411624285@nixpkgs.nixlore.dev>
In-Reply-To: <36661@nixpkgs.nixlore.dev>
References: <36661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36661#issuecomment-411624285
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36661&attempt_id=b38ae70a-1581-450f-aecf-e8bd8ad78afd)

Attempted: phrasendrescher

Partial log (click to expand)
```
checking whether stripping libraries is possible... yes
checking if libtool supports shared libraries... yes
checking whether to build shared libraries... yes
checking whether to build static libraries... no
checking for ANSI C header files... (cached) yes
checking for libssh2_userauth_list in -lssh2... yes
checking for SSL_library_init in -lcrypto... no
configure: error: "Error! You need to have libcrypto installed"
builder for '/nix/store/cgdqk4imrfwaimmhbzv1zcsblfap2nja-phrasendrescher-1.2.2b.drv' failed with exit code 1
error: build of '/nix/store/cgdqk4imrfwaimmhbzv1zcsblfap2nja-phrasendrescher-1.2.2b.drv' failed
```
