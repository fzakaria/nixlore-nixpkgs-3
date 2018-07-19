From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mattermost: 5.0.0 -> 5.1.0
Date: Thu, 19 Jul 2018 19:25:39 +0000
Message-ID: <43826.c406387408@nixpkgs.nixlore.dev>
In-Reply-To: <43826@nixpkgs.nixlore.dev>
References: <43826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43826#issuecomment-406387408
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43826&attempt_id=c12a5d21-afd8-470c-a7e3-9ff4f6cc7784)

Attempted: mattermost

Partial log (click to expand)
```
shrinking /nix/store/vvp288hkdfj5g0zdbdj847r3vg2qp3jz-mattermost-server-5.1.0-bin/bin/mattermost
shrinking /nix/store/vvp288hkdfj5g0zdbdj847r3vg2qp3jz-mattermost-server-5.1.0-bin/bin/platform
strip is /nix/store/7iyn7gn33i7xxjgmwf25k20246y6nd9d-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/vvp288hkdfj5g0zdbdj847r3vg2qp3jz-mattermost-server-5.1.0-bin/bin
patching script interpreter paths in /nix/store/vvp288hkdfj5g0zdbdj847r3vg2qp3jz-mattermost-server-5.1.0-bin
checking for references to /build in /nix/store/vvp288hkdfj5g0zdbdj847r3vg2qp3jz-mattermost-server-5.1.0-bin...
strip is /nix/store/7iyn7gn33i7xxjgmwf25k20246y6nd9d-binutils-2.30/bin/strip
building '/nix/store/n26xdxwg9yi5axh7dpmk6yc85s5pykrf-mattermost-5.1.0.drv'...
created 6 symlinks in user environment
/nix/store/c3988y79w495hg287wrvgqsgc8knqmfm-mattermost-5.1.0
```
