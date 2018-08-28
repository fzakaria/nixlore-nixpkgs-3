From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] e2fsprogs: fix w/musl, __GNUC_PREREQ is glibc-ism
Date: Tue, 28 Aug 2018 13:12:33 +0000
Message-ID: <45703.c416578812@nixpkgs.nixlore.dev>
In-Reply-To: <45703@nixpkgs.nixlore.dev>
References: <45703@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45703#issuecomment-416578812
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45703&attempt_id=c74d4a05-9a43-417b-bedd-cb2e5bc5674f)

Attempted: e2fsprogs

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/vr2as7f21kyy8zq3x2170knjz7xx8yz6-e2fsprogs-1.44.4-man
gzipping man pages under /nix/store/vr2as7f21kyy8zq3x2170knjz7xx8yz6-e2fsprogs-1.44.4-man/share/man/
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/vr2as7f21kyy8zq3x2170knjz7xx8yz6-e2fsprogs-1.44.4-man
checking for references to /build in /nix/store/vr2as7f21kyy8zq3x2170knjz7xx8yz6-e2fsprogs-1.44.4-man...
shrinking RPATHs of ELF executables and libraries in /nix/store/avwzg6b91fryp3kspbqg8viwciapiyvl-e2fsprogs-1.44.4-info
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/avwzg6b91fryp3kspbqg8viwciapiyvl-e2fsprogs-1.44.4-info
checking for references to /build in /nix/store/avwzg6b91fryp3kspbqg8viwciapiyvl-e2fsprogs-1.44.4-info...
/nix/store/spfi77j1a92wk65sj325hs8lakiv3miw-e2fsprogs-1.44.4-bin
```
