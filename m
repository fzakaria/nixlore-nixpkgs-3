From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] efl: patch binary to handle manual dependency on libcurl.so
Date: Tue, 27 Mar 2018 19:08:14 +0000
Message-ID: <37920.c376640070@nixpkgs.nixlore.dev>
In-Reply-To: <37920@nixpkgs.nixlore.dev>
References: <37920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37920#issuecomment-376640070
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37920&attempt_id=e3e52a68-d89c-468e-8cd4-2267b6ef8ff1)

Attempted: enlightenment

The following builds were skipped because they don't evaluate on aarch64-linux: efl, econnman, ephoto, rage, terminology

Partial log (click to expand)
```
cannot build derivation '/nix/store/fbq8kc3247a4lsch90v1rkw6bv9s7qkk-efl-1.20.7.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/9piai2wfkixbrhy3xmrdl3v9r1ig3pqz-gst-plugins-bad-1.12.3.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/92wjazfxwjpwv6zkqr6xkdxcy1illhny-hook.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/dyrmia8zzmz7fp9fmdgjla1yx7zgmfhb-enlightenment-0.22.2.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/j37c78q02k3m10q9vcpv5psf0dfgcw60-ephoto-1.5.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/yfip8i98gw1isggfsa80kidh10gmd4xp-python2.7-python-efl-1.20.0.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/kp54rkyb7fl0md3rbmy99ixamcivn3p1-rage-0.3.0.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/6bxq00y381xy4nqp3r1gdryapncll5dp-terminology-1.1.1.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/rjwxla17a4k92qpi19dymmfxz99zf9mx-econnman-1.1.drv': 2 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/6bxq00y381xy4nqp3r1gdryapncll5dp-terminology-1.1.1.drv', '/nix/store/dyrmia8zzmz7fp9fmdgjla1yx7zgmfhb-enlightenment-0.22.2.drv', '/nix/store/fbq8kc3247a4lsch90v1rkw6bv9s7qkk-efl-1.20.7.drv', '/nix/store/j37c78q02k3m10q9vcpv5psf0dfgcw60-ephoto-1.5.drv', '/nix/store/kp54rkyb7fl0md3rbmy99ixamcivn3p1-rage-0.3.0.drv', '/nix/store/rjwxla17a4k92qpi19dymmfxz99zf9mx-econnman-1.1.drv' failed
```
