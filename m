From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] heptio-ark: 0.7.1 -> 0.9.0
Date: Wed, 11 Jul 2018 19:54:45 +0000
Message-ID: <43381.c404290526@nixpkgs.nixlore.dev>
In-Reply-To: <43381@nixpkgs.nixlore.dev>
References: <43381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43381#issuecomment-404290526
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43381&attempt_id=b0480f1d-a842-4174-bddb-2b1fd6853bd2)

Attempted: heptio-ark

Partial log (click to expand)
```
shrinking /nix/store/522zcy04pian6ykqivpmvl7mpv3qamji-heptio-ark-0.9.0-bin/bin/ark-restic-restore-helper
cannot find section .dynamic
shrinking /nix/store/522zcy04pian6ykqivpmvl7mpv3qamji-heptio-ark-0.9.0-bin/bin/ark
strip is /nix/store/0pjsgkxz0rp5baycq5sp2s72lrr5q9sg-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/522zcy04pian6ykqivpmvl7mpv3qamji-heptio-ark-0.9.0-bin/bin
patching script interpreter paths in /nix/store/522zcy04pian6ykqivpmvl7mpv3qamji-heptio-ark-0.9.0-bin
checking for references to /build in /nix/store/522zcy04pian6ykqivpmvl7mpv3qamji-heptio-ark-0.9.0-bin...
cannot find section .dynamic
strip is /nix/store/0pjsgkxz0rp5baycq5sp2s72lrr5q9sg-binutils-2.30/bin/strip
/nix/store/522zcy04pian6ykqivpmvl7mpv3qamji-heptio-ark-0.9.0-bin
```
