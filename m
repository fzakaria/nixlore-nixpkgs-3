From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] weechat: 2.2 -> 2.3
Date: Thu, 25 Oct 2018 12:00:58 +0000
Message-ID: <49097.c433023418@nixpkgs.nixlore.dev>
In-Reply-To: <49097@nixpkgs.nixlore.dev>
References: <49097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49097#issuecomment-433023418
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49097&attempt_id=30f4aa86-8eda-47c8-8c75-56982a8f0272)

Attempted: weechat

Partial log (click to expand)
```
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/0qyyqd8mjjly54pi40d3k013asl4jqc4-weechat-2.3-python/lib
patching script interpreter paths in /nix/store/0qyyqd8mjjly54pi40d3k013asl4jqc4-weechat-2.3-python
checking for references to /build in /nix/store/0qyyqd8mjjly54pi40d3k013asl4jqc4-weechat-2.3-python...
building '/nix/store/k3bmva209g5iwdw8y1wgdy354w7vdwyc-weechat-plugins.drv'...
building '/nix/store/3v4qmm0a9cldgg5dh0839fsxn918pshm-weechat-headless.drv'...
building '/nix/store/2x73px9jp43crblbqxdy3zb4z3fvj54c-weechat.drv'...
building '/nix/store/0shnvc0i2g0hmjv1cp8ks747i1dj3lmi-weechat-bin-env-2.3.drv'...
created 2 symlinks in user environment
/nix/store/dv92h544sfdgz4ipxs9pbbpb58yys70v-weechat-bin-env-2.3
```
