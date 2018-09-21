From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] youtube-dl: 2018.09.10 -> 2018.09.18
Date: Fri, 21 Sep 2018 20:46:15 +0000
Message-ID: <47151.c423665659@nixpkgs.nixlore.dev>
In-Reply-To: <47151@nixpkgs.nixlore.dev>
References: <47151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47151#issuecomment-423665659
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47151&attempt_id=3bb60c10-3ed9-4ec7-b6d4-5c03cb0eda9d)

Attempted: youtube-dl

Partial log (click to expand)
```
Successfully installed youtube-dl-2018.9.18
/build/youtube-dl
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/vf5lsgbdh33zly6vlf4sxmggmfxs1vbl-python3.6-youtube-dl-2018.09.18
gzipping man pages under /nix/store/vf5lsgbdh33zly6vlf4sxmggmfxs1vbl-python3.6-youtube-dl-2018.09.18/share/man/
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/vf5lsgbdh33zly6vlf4sxmggmfxs1vbl-python3.6-youtube-dl-2018.09.18/lib  /nix/store/vf5lsgbdh33zly6vlf4sxmggmfxs1vbl-python3.6-youtube-dl-2018.09.18/bin
patching script interpreter paths in /nix/store/vf5lsgbdh33zly6vlf4sxmggmfxs1vbl-python3.6-youtube-dl-2018.09.18
checking for references to /build in /nix/store/vf5lsgbdh33zly6vlf4sxmggmfxs1vbl-python3.6-youtube-dl-2018.09.18...
wrapping `/nix/store/vf5lsgbdh33zly6vlf4sxmggmfxs1vbl-python3.6-youtube-dl-2018.09.18/bin/youtube-dl'...
```
