From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] asymptote: 2.41 -> 2.42
Date: Sun, 08 Apr 2018 06:03:33 +0000
Message-ID: <38601.c379523282@nixpkgs.nixlore.dev>
In-Reply-To: <38601@nixpkgs.nixlore.dev>
References: <38601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38601#issuecomment-379523282
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38601&attempt_id=1a8b2ca6-94e3-405b-9d31-09c77c1b4c2d)

Attempted: asymptote

Partial log (click to expand)
```
    gc_allocator(const gc_allocator&) throw() {}
    ^
/nix/store/mhxplaan93d6lja3vnzxsi5gcvdb0vbc-libc++-5.0.1/include/c++/v1/memory:1558:69: note: passing argument to parameter '__a' here
        select_on_container_copy_construction(const allocator_type& __a)
                                                                    ^
1 error generated.
make: *** [Makefile:319: settings.o] Error 1
make: *** Waiting for unfinished jobs....
builder for '/nix/store/sa0j8i40l7fkyf1qz9b4nx0x2vji9qlc-asymptote-2.42.drv' failed with exit code 2
[31;1merror:[0m build of '/nix/store/sa0j8i40l7fkyf1qz9b4nx0x2vji9qlc-asymptote-2.42.drv' failed
```
