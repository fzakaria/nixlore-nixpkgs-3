From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libuv: 1.23.1 -> 1.23.2
Date: Fri, 09 Nov 2018 18:01:58 +0000
Message-ID: <50044.c437443433@nixpkgs.nixlore.dev>
In-Reply-To: <50044@nixpkgs.nixlore.dev>
References: <50044@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50044#issuecomment-437443433
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unexpected error: command failed with exit code 1 on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50044&attempt_id=ba8d3271-3a45-44e9-8fbf-a012cb418270)

Attempted: libuv

Partial log (click to expand)
```
cannot build derivation '/nix/store/ww2zfwb4zz39n1whcwdxmcq9zxsgd1sr-gettext-0.19.8.1.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/ilgdlbn3fcil3kalw4kscfbbc3jpjz0m-perl5.28.0-gettext-1.07.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/4wk4chvvpg8hpqiaq8xr4hjgsgdb15hq-help2man-1.47.7.drv': 4 dependencies couldn't be built
cannot build derivation '/nix/store/9r2lxa36gcll3bx0nhkq2h6b6zclqhn2-libtool-2.4.6.drv': 4 dependencies couldn't be built
output '/nix/store/f0ilrya5bvi8g8xhsk85317vy226y643-stdenv-darwin' is not allowed to refer to the following paths:
     /nix/store/2ws9cmamvr7xyvdg4d2nnd1bmr1zjrrq-bootstrap-tools
cannot build derivation '/nix/store/rr7blj1byprpbqs9p2yn8vblay301j10-mirrors-list.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/phb7lg72hxjyy5bdia0zn09b2kl07j86-source.drv': 4 dependencies couldn't be built
cannot build derivation '/nix/store/mxg7navm136fiirnrkwqcz3xdmmbvm83-libuv-1.23.2.drv': 6 dependencies couldn't be built
error: build of '/nix/store/mxg7navm136fiirnrkwqcz3xdmmbvm83-libuv-1.23.2.drv' failed
```
