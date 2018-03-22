From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] various cleanups of meson projects
Date: Thu, 22 Mar 2018 08:56:05 +0000
Message-ID: <37613.c375223137@nixpkgs.nixlore.dev>
In-Reply-To: <37613@nixpkgs.nixlore.dev>
References: <37613@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37613#issuecomment-375223137
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37613&attempt_id=07c68702-1605-4a2e-a5ae-e13ff74c70a7)

Attempted: colord, dbus-broker, deja-dup, pipewire

Partial log (click to expand)
```
  File "/nix/store/b8gd0cbvkm59x8flbc53bvsvmskyig5a-python3-3.6.4/lib/python3.6/os.py", line 210, in makedirs
    makedirs(head, mode, exist_ok)
  File "/nix/store/b8gd0cbvkm59x8flbc53bvsvmskyig5a-python3-3.6.4/lib/python3.6/os.py", line 220, in makedirs
    mkdir(name, mode)
PermissionError: [Errno 13] Permission denied: '/1rz4g4znpzjwh1xymhjpm42vipw92pr73vdgl6xs1hycac8kf2n9'
FAILED: meson-install 
/nix/store/b8gd0cbvkm59x8flbc53bvsvmskyig5a-python3-3.6.4/bin/python3.6m /nix/store/n0m1fh2cfp751ifdakwxgl3ngf4cxamm-meson-0.44.0/bin/meson --internal install /tmp/nix-build-deja-dup-36.3.drv-0/deja-dup-36.3/build/meson-private/install.dat
ninja: build stopped: subcommand failed.
builder for ‘/nix/store/p6r3bv27z5y2m5l7q5lq0l17hn35ycq9-deja-dup-36.3.drv’ failed with exit code 1
error: build of ‘/nix/store/1z6xw1nx4pzqhfar399lab93wbydyw3c-dbus-broker-11.drv’, ‘/nix/store/i0d5013vy2ynyzjkc58ryzpyynkwnqvr-pipewire-0.1.9.drv’, ‘/nix/store/p24j628l4vi1cx94sk3j2n5pr7lhin3v-colord-1.4.2.drv’, ‘/nix/store/p6r3bv27z5y2m5l7q5lq0l17hn35ycq9-deja-dup-36.3.drv’ failed
```
