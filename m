From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] calamares: 3.2.1 -> 3.2.2
Date: Fri, 07 Sep 2018 10:04:28 +0000
Message-ID: <46307.c419390530@nixpkgs.nixlore.dev>
In-Reply-To: <46307@nixpkgs.nixlore.dev>
References: <46307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46307#issuecomment-419390530
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46307&attempt_id=2ef95568-f5d3-4956-9616-fc5e383d51cc)

Attempted: calamares

Partial log (click to expand)
```
shrinking /nix/store/hyfjysykjny1jn7x5z9i33w1ai2nl8xp-calamares-3.2.2/lib/calamares/modules/finished/libcalamares_viewmodule_finished.so
shrinking /nix/store/hyfjysykjny1jn7x5z9i33w1ai2nl8xp-calamares-3.2.2/lib/calamares/modules/partition/libcalamares_viewmodule_partition.so
shrinking /nix/store/hyfjysykjny1jn7x5z9i33w1ai2nl8xp-calamares-3.2.2/bin/calamares
gzipping man pages under /nix/store/hyfjysykjny1jn7x5z9i33w1ai2nl8xp-calamares-3.2.2/share/man/
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/hyfjysykjny1jn7x5z9i33w1ai2nl8xp-calamares-3.2.2/lib  /nix/store/hyfjysykjny1jn7x5z9i33w1ai2nl8xp-calamares-3.2.2/bin
patching script interpreter paths in /nix/store/hyfjysykjny1jn7x5z9i33w1ai2nl8xp-calamares-3.2.2
checking for references to /build in /nix/store/hyfjysykjny1jn7x5z9i33w1ai2nl8xp-calamares-3.2.2...
postPatchMkspecs
/nix/store/hyfjysykjny1jn7x5z9i33w1ai2nl8xp-calamares-3.2.2
```
