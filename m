From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] trivial: random fixes
Date: Sat, 17 Nov 2018 10:31:12 +0000
Message-ID: <50491.c439606677@nixpkgs.nixlore.dev>
In-Reply-To: <50491@nixpkgs.nixlore.dev>
References: <50491@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50491#issuecomment-439606677
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50491&attempt_id=d94fdb9d-a085-468f-8e23-77322a325080)

Attempted: vlc

Partial log (click to expand)
```
/nix/store/l5dgjfx95ipfygwvnpfsnv1k71nc3alc-vlc-3.0.4/share/vlc/utils/audio-vlc-default.sh: interpreter directive changed from "/bin/sh" to "/nix/store/r47p5pzx52m3n34vdgqpk5rvqgm0m24m-bash-4.4-p23/bin/sh"
/nix/store/l5dgjfx95ipfygwvnpfsnv1k71nc3alc-vlc-3.0.4/bin/nvlc: interpreter directive changed from " /bin/sh" to "/nix/store/r47p5pzx52m3n34vdgqpk5rvqgm0m24m-bash-4.4-p23/bin/sh"
/nix/store/l5dgjfx95ipfygwvnpfsnv1k71nc3alc-vlc-3.0.4/bin/rvlc: interpreter directive changed from " /bin/sh" to "/nix/store/r47p5pzx52m3n34vdgqpk5rvqgm0m24m-bash-4.4-p23/bin/sh"
/nix/store/l5dgjfx95ipfygwvnpfsnv1k71nc3alc-vlc-3.0.4/bin/qvlc: interpreter directive changed from " /bin/sh" to "/nix/store/r47p5pzx52m3n34vdgqpk5rvqgm0m24m-bash-4.4-p23/bin/sh"
/nix/store/l5dgjfx95ipfygwvnpfsnv1k71nc3alc-vlc-3.0.4/bin/cvlc: interpreter directive changed from " /bin/sh" to "/nix/store/r47p5pzx52m3n34vdgqpk5rvqgm0m24m-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/l5dgjfx95ipfygwvnpfsnv1k71nc3alc-vlc-3.0.4...
postPatchMkspecs
cannot link '/nix/store/.links/1sd5hvgszj6almllszw0fr86vizjznv4ps7f3pjz8iwfkd5qnxls' to '/nix/store/l5dgjfx95ipfygwvnpfsnv1k71nc3alc-vlc-3.0.4/lib/vlc/plugins/audio_filter/libscaletempo_plugin.la': No space left on device
cannot link '/nix/store/.links/1l45rflvam2pkaidfwrw1ib2g50g51fa1a1n3z0zrxggw3zlvz91' to '/nix/store/l5dgjfx95ipfygwvnpfsnv1k71nc3alc-vlc-3.0.4/lib/vlc/plugins/demux/libmpgv_plugin.la': No space left on device
/nix/store/l5dgjfx95ipfygwvnpfsnv1k71nc3alc-vlc-3.0.4
```
