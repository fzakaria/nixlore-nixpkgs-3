From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xineLib: 1.2.6 -> 1.2.9
Date: Wed, 21 Mar 2018 15:17:50 +0000
Message-ID: <37573.c374975121@nixpkgs.nixlore.dev>
In-Reply-To: <37573@nixpkgs.nixlore.dev>
References: <37573@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37573#issuecomment-374975121
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37573&attempt_id=cd1b2fe1-89f0-407f-8fc0-1486609aacab)

Attempted: xineLib

Partial log (click to expand)
```
shrinking /nix/store/hfzmi7i16a8yl9szh1bl3gs14dpln351-xine-lib-1.2.9/lib/xine/plugins/2.7/xineplug_ao_out_alsa.so
shrinking /nix/store/hfzmi7i16a8yl9szh1bl3gs14dpln351-xine-lib-1.2.9/lib/xine/plugins/2.7/xineplug_ao_out_oss.so
shrinking /nix/store/hfzmi7i16a8yl9szh1bl3gs14dpln351-xine-lib-1.2.9/lib/libxine.so.2.7.0
gzipping man pages under /nix/store/hfzmi7i16a8yl9szh1bl3gs14dpln351-xine-lib-1.2.9/share/man/
strip is /nix/store/3zq400fri5dv7d30lpxlqm2v9y1iis6j-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/hfzmi7i16a8yl9szh1bl3gs14dpln351-xine-lib-1.2.9/lib  /nix/store/hfzmi7i16a8yl9szh1bl3gs14dpln351-xine-lib-1.2.9/bin
patching script interpreter paths in /nix/store/hfzmi7i16a8yl9szh1bl3gs14dpln351-xine-lib-1.2.9
/nix/store/hfzmi7i16a8yl9szh1bl3gs14dpln351-xine-lib-1.2.9/bin/xine-config: interpreter directive changed from "/bin/sh" to "/nix/store/3gg2p6n4kv2f0lsxd41f5iz1ivkbzyzr-bash-4.4-p19/bin/sh"
checking for references to /build in /nix/store/hfzmi7i16a8yl9szh1bl3gs14dpln351-xine-lib-1.2.9...
/nix/store/hfzmi7i16a8yl9szh1bl3gs14dpln351-xine-lib-1.2.9
```
