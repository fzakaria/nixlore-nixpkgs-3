From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] riemann_c_client: 1.10.1 -> 1.10.2
Date: Wed, 04 Jul 2018 02:03:39 +0000
Message-ID: <42961.c402341340@nixpkgs.nixlore.dev>
In-Reply-To: <42961@nixpkgs.nixlore.dev>
References: <42961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42961#issuecomment-402341340
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42961&attempt_id=a5e4d256-34f0-429a-b0db-a1b571a62f6b)

Attempted: collectd

Partial log (click to expand)
```
shrinking /nix/store/7dxij5yb9sc5xmjcwqxc9dpkxkkcsam4-collectd-5.8.0/bin/collectd-tg
shrinking /nix/store/7dxij5yb9sc5xmjcwqxc9dpkxkkcsam4-collectd-5.8.0/bin/collectdctl
shrinking /nix/store/7dxij5yb9sc5xmjcwqxc9dpkxkkcsam4-collectd-5.8.0/sbin/collectd
shrinking /nix/store/7dxij5yb9sc5xmjcwqxc9dpkxkkcsam4-collectd-5.8.0/sbin/collectdmon
gzipping man pages under /nix/store/7dxij5yb9sc5xmjcwqxc9dpkxkkcsam4-collectd-5.8.0/share/man/
strip is /nix/store/4qvrxzxa535y8304mk195x50b6p9607d-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/7dxij5yb9sc5xmjcwqxc9dpkxkkcsam4-collectd-5.8.0/lib  /nix/store/7dxij5yb9sc5xmjcwqxc9dpkxkkcsam4-collectd-5.8.0/bin  /nix/store/7dxij5yb9sc5xmjcwqxc9dpkxkkcsam4-collectd-5.8.0/sbin
patching script interpreter paths in /nix/store/7dxij5yb9sc5xmjcwqxc9dpkxkkcsam4-collectd-5.8.0
checking for references to /build in /nix/store/7dxij5yb9sc5xmjcwqxc9dpkxkkcsam4-collectd-5.8.0...
moving /nix/store/7dxij5yb9sc5xmjcwqxc9dpkxkkcsam4-collectd-5.8.0/sbin/* to /nix/store/7dxij5yb9sc5xmjcwqxc9dpkxkkcsam4-collectd-5.8.0/bin
```
