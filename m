From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] frostwire-bin: 6.7.1 -> 6.7.2
Date: Fri, 07 Sep 2018 05:46:25 +0000
Message-ID: <46283.c419329773@nixpkgs.nixlore.dev>
In-Reply-To: <46283@nixpkgs.nixlore.dev>
References: <46283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46283#issuecomment-419329773
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46283&attempt_id=0a075739-9a7c-448c-b8c9-882ad9534ab1)

Attempted: frostwire-bin

Partial log (click to expand)
```
shrinking /nix/store/3zh98hynvr88jnylisj27fz00zf2m7hp-frostwire-6.7.2/share/java/libSystemUtilities.so
shrinking /nix/store/3zh98hynvr88jnylisj27fz00zf2m7hp-frostwire-6.7.2/share/java/libSystemUtilitiesX86.so
shrinking /nix/store/3zh98hynvr88jnylisj27fz00zf2m7hp-frostwire-6.7.2/share/java/libjlibtorrent.so
shrinking /nix/store/3zh98hynvr88jnylisj27fz00zf2m7hp-frostwire-6.7.2/share/java/libjlibtorrentX86.so
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/3zh98hynvr88jnylisj27fz00zf2m7hp-frostwire-6.7.2/bin
patching script interpreter paths in /nix/store/3zh98hynvr88jnylisj27fz00zf2m7hp-frostwire-6.7.2
/nix/store/3zh98hynvr88jnylisj27fz00zf2m7hp-frostwire-6.7.2/share/java/frostwire: interpreter directive changed from "/bin/bash" to "/nix/store/czx8vkrb9jdgjyz8qfksh10vrnqa723l-bash-4.4-p23/bin/bash"
checking for references to /build in /nix/store/3zh98hynvr88jnylisj27fz00zf2m7hp-frostwire-6.7.2...
/nix/store/3zh98hynvr88jnylisj27fz00zf2m7hp-frostwire-6.7.2
```
