From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] atk: 2.26.1 -> 2.28.1
Date: Wed, 14 Mar 2018 07:13:15 +0000
Message-ID: <36960.c372925776@nixpkgs.nixlore.dev>
In-Reply-To: <36960@nixpkgs.nixlore.dev>
References: <36960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36960#issuecomment-372925776
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36960&attempt_id=15d7f258-17db-416c-8d95-9758152f19a0)

Attempted: atk

Partial log (click to expand)
```
         <http://www.gnu.org/software/autoconf>
         <http://www.gnu.org/software/m4/>
         <http://www.perl.org/>
make: *** [Makefile:444: aclocal.m4] Error 127
builder for '/nix/store/v99zc4hj51zkwjpvi3l961yd6i5pv7sp-pixman-0.34.0.drv' failed with exit code 2
cannot build derivation '/nix/store/1qy47dwji047sbh00wqpwllgz4980jn6-cairo-1.14.10.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/ndp1ahi8bw6gbvgvk7rqj52mh82481db-absolute_gir_path.patch.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/l2jkmc0kqkil02w36yj8l1lqfzp8rcmk-gobject-introspection-1.54.1.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/snddxpwhfhf9ay0p8a4dcyy0kaqlkma7-atk-2.28.1.drv': 1 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/snddxpwhfhf9ay0p8a4dcyy0kaqlkma7-atk-2.28.1.drv' failed
```
