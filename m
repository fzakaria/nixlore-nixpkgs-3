From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages.sysdig: 0.20.0 -> 0.21.0
Date: Sun, 01 Apr 2018 05:34:36 +0000
Message-ID: <38281.c377755703@nixpkgs.nixlore.dev>
In-Reply-To: <38281@nixpkgs.nixlore.dev>
References: <38281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38281#issuecomment-377755703
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38281&attempt_id=c7445f28-6f73-4c1c-bb88-d5d8aaa819fb)

Attempted: linuxPackages.sysdig

Partial log (click to expand)
```
                                                                      ^~~~~~~~~~
/build/source/userspace/libsinsp/chisel.cpp: In static member function 'static void sinsp_chisel::get_chisel_list(std::vector<chisel_desc>*)':
/build/source/userspace/libsinsp/chisel.cpp:1110:13: warning: 'dir.tinydir_dir::has_next' may be used uninitialized in this function [-Wmaybe-uninitialized]
   while(dir.has_next)
         ~~~~^~~~~~~~
[ 93%] Linking CXX static library libsinsp.a
[ 93%] Built target sinsp
make: *** [Makefile:152: all] Error 2
builder for '/nix/store/byhsb2cdj7sgl5999fjgrkhhk6v0qnpf-sysdig-0.21.0.drv' failed with exit code 2
[31;1merror:[0m build of '/nix/store/byhsb2cdj7sgl5999fjgrkhhk6v0qnpf-sysdig-0.21.0.drv' failed
```
