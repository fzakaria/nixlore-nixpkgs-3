From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] maxscale: init at 2.1.17
Date: Fri, 11 May 2018 19:22:08 +0000
Message-ID: <33835.c388461531@nixpkgs.nixlore.dev>
In-Reply-To: <33835@nixpkgs.nixlore.dev>
References: <33835@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33835#issuecomment-388461531
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.33835&attempt_id=81a38527-9c66-405c-8627-4fd26e56abe3)

Attempted: maxscale

Partial log (click to expand)
```
shrinking /nix/store/iigm707qwrh70gcsq5yissddz06vl115-maxscale-2.1.16/lib/maxscale/libcli.so.1.0.0
shrinking /nix/store/iigm707qwrh70gcsq5yissddz06vl115-maxscale-2.1.16/lib/maxscale/libbinlogrouter.so.2.0.0
shrinking /nix/store/iigm707qwrh70gcsq5yissddz06vl115-maxscale-2.1.16/lib/maxscale/libmaxscale-common.so.1.0.0
shrinking /nix/store/iigm707qwrh70gcsq5yissddz06vl115-maxscale-2.1.16/lib/maxscale/libqc_dummy.so.1.0.0
shrinking /nix/store/iigm707qwrh70gcsq5yissddz06vl115-maxscale-2.1.16/lib/maxscale/libqc_sqlite.so.1.0.0
gzipping man pages under /nix/store/iigm707qwrh70gcsq5yissddz06vl115-maxscale-2.1.16/share/man/
patching script interpreter paths in /nix/store/iigm707qwrh70gcsq5yissddz06vl115-maxscale-2.1.16
/nix/store/iigm707qwrh70gcsq5yissddz06vl115-maxscale-2.1.16/bin/create_grants: interpreter directive changed from "/bin/bash" to "/nix/store/a4qslf0yfs44mhnbagarn232sjnckhy0-bash-4.4-p19/bin/bash"
checking for references to /build in /nix/store/iigm707qwrh70gcsq5yissddz06vl115-maxscale-2.1.16...
/nix/store/iigm707qwrh70gcsq5yissddz06vl115-maxscale-2.1.16
```
