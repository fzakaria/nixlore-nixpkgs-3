From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] openresty: 1.9.3.1 -> 1.13.6.1
Date: Sun, 04 Mar 2018 19:41:37 +0000
Message-ID: <36289.c370257397@nixpkgs.nixlore.dev>
In-Reply-To: <36289@nixpkgs.nixlore.dev>
References: <36289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36289#issuecomment-370257397
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36289&attempt_id=bcf7b34b-d907-4a2e-a3bf-3ee3d04a0aa1)

Partial log (click to expand)
```
shrinking /nix/store/vfp6g4fh0ddjchj7xjbfdycza0aaq737-openresty-1.13.6.1/lualib/redis/parser.so
shrinking /nix/store/vfp6g4fh0ddjchj7xjbfdycza0aaq737-openresty-1.13.6.1/lualib/rds/parser.so
shrinking /nix/store/vfp6g4fh0ddjchj7xjbfdycza0aaq737-openresty-1.13.6.1/lualib/cjson.so
shrinking /nix/store/vfp6g4fh0ddjchj7xjbfdycza0aaq737-openresty-1.13.6.1/luajit/bin/luajit-2.1.0-beta3
shrinking /nix/store/vfp6g4fh0ddjchj7xjbfdycza0aaq737-openresty-1.13.6.1/luajit/lib/libluajit-5.1.so.2.1.0
shrinking /nix/store/vfp6g4fh0ddjchj7xjbfdycza0aaq737-openresty-1.13.6.1/nginx/sbin/nginx
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/vfp6g4fh0ddjchj7xjbfdycza0aaq737-openresty-1.13.6.1/bin 
patching script interpreter paths in /nix/store/vfp6g4fh0ddjchj7xjbfdycza0aaq737-openresty-1.13.6.1
checking for references to /tmp/nix-build-openresty-1.13.6.1.drv-0 in /nix/store/vfp6g4fh0ddjchj7xjbfdycza0aaq737-openresty-1.13.6.1...
```
