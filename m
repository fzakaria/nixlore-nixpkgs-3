From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postgresql: fix tzdata path
Date: Sat, 11 Aug 2018 18:41:04 +0000
Message-ID: <44913.c412294080@nixpkgs.nixlore.dev>
In-Reply-To: <44913@nixpkgs.nixlore.dev>
References: <44913@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44913#issuecomment-412294080
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44913&attempt_id=afb546ee-d9fe-45ff-b917-199f57f8091e)

Attempted: postgresql

Partial log (click to expand)
```
checking for references to /build in /nix/store/3l56d7xzjrss8ydwmw8bpb0g3wsi9b0v-postgresql-9.6.9-lib...
shrinking RPATHs of ELF executables and libraries in /nix/store/bjkqiax7010r70vj79v3a6rlizrzz8wy-postgresql-9.6.9-doc
strip is /nix/store/gpc2wld1s0c6qzx9326cwn1wcx29xzsj-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/bjkqiax7010r70vj79v3a6rlizrzz8wy-postgresql-9.6.9-doc
checking for references to /build in /nix/store/bjkqiax7010r70vj79v3a6rlizrzz8wy-postgresql-9.6.9-doc...
shrinking RPATHs of ELF executables and libraries in /nix/store/m0npq3ggw7a5q6caci9s8p2c1s8m6hpb-postgresql-9.6.9-man
gzipping man pages under /nix/store/m0npq3ggw7a5q6caci9s8p2c1s8m6hpb-postgresql-9.6.9-man/share/man/
strip is /nix/store/gpc2wld1s0c6qzx9326cwn1wcx29xzsj-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/m0npq3ggw7a5q6caci9s8p2c1s8m6hpb-postgresql-9.6.9-man
checking for references to /build in /nix/store/m0npq3ggw7a5q6caci9s8p2c1s8m6hpb-postgresql-9.6.9-man...
```
