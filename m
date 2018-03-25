From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ptlib: fix build
Date: Sun, 25 Mar 2018 16:28:30 +0000
Message-ID: <37772.c375983321@nixpkgs.nixlore.dev>
In-Reply-To: <37772@nixpkgs.nixlore.dev>
References: <37772@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37772#issuecomment-375983321
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37772&attempt_id=a58525ff-2c98-4e0c-bb44-8223e2f91541)

Attempted: opal

Partial log (click to expand)
```
     int lmax;
         ^~~~
make[3]: Leaving directory '/build/opal-3.10.10/plugins/video/H.263-1998'
make[2]: *** [Makefile:6: all] Error 2
make[2]: Leaving directory '/build/opal-3.10.10/plugins'
make[1]: *** [Makefile:578: subdirs] Error 2
make[1]: Leaving directory '/build/opal-3.10.10'
make: *** [Makefile:728: opt] Error 2
builder for '/nix/store/7n735rzayixks51zbdhzhwnm9cxc5mwy-opal-3.10.10.drv' failed with exit code 2
[31;1merror:[0m build of '/nix/store/7n735rzayixks51zbdhzhwnm9cxc5mwy-opal-3.10.10.drv' failed
```
