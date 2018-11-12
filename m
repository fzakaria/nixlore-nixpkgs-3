From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] youtube-dl: 2018.10.29 -> 2018.11.07 (release-18.09 backport)
Date: Mon, 12 Nov 2018 11:20:14 +0000
Message-ID: <50260.c437844587@nixpkgs.nixlore.dev>
In-Reply-To: <50260@nixpkgs.nixlore.dev>
References: <50260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50260#issuecomment-437844587
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50260&attempt_id=5535e8f3-2771-4f65-873f-02c139696b84)

Attempted: youtube-dl

Partial log (click to expand)
```
Successfully installed youtube-dl-2018.11.7
/build/youtube-dl
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/nnbvads0zwqsd96dymkz6g1jx1bc9mlk-python3.6-youtube-dl-2018.11.07
gzipping man pages under /nix/store/nnbvads0zwqsd96dymkz6g1jx1bc9mlk-python3.6-youtube-dl-2018.11.07/share/man/
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/nnbvads0zwqsd96dymkz6g1jx1bc9mlk-python3.6-youtube-dl-2018.11.07/lib  /nix/store/nnbvads0zwqsd96dymkz6g1jx1bc9mlk-python3.6-youtube-dl-2018.11.07/bin
patching script interpreter paths in /nix/store/nnbvads0zwqsd96dymkz6g1jx1bc9mlk-python3.6-youtube-dl-2018.11.07
checking for references to /build in /nix/store/nnbvads0zwqsd96dymkz6g1jx1bc9mlk-python3.6-youtube-dl-2018.11.07...
wrapping `/nix/store/nnbvads0zwqsd96dymkz6g1jx1bc9mlk-python3.6-youtube-dl-2018.11.07/bin/youtube-dl'...
```
