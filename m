From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xineLib: 1.2.6 -> 1.2.9
Date: Wed, 21 Mar 2018 15:21:02 +0000
Message-ID: <37573.c374976308@nixpkgs.nixlore.dev>
In-Reply-To: <37573@nixpkgs.nixlore.dev>
References: <37573@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37573#issuecomment-374976308
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37573&attempt_id=78d45dab-903e-4e5a-a8cf-8e195f9e5eac)

Attempted: xineLib

Partial log (click to expand)
```
shrinking /nix/store/hnckr7rw59jim490swa9xq3nbn98c411-xine-lib-1.2.9/lib/xine/plugins/2.7/xineplug_vo_out_aa.so
shrinking /nix/store/hnckr7rw59jim490swa9xq3nbn98c411-xine-lib-1.2.9/lib/xine/plugins/2.7/xineplug_decode_spucmml.so
shrinking /nix/store/hnckr7rw59jim490swa9xq3nbn98c411-xine-lib-1.2.9/lib/libxine.so.2.7.0
gzipping man pages under /nix/store/hnckr7rw59jim490swa9xq3nbn98c411-xine-lib-1.2.9/share/man/
strip is /nix/store/fzcs0fn6bb04m82frhlb78nc03ny3w55-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/hnckr7rw59jim490swa9xq3nbn98c411-xine-lib-1.2.9/lib  /nix/store/hnckr7rw59jim490swa9xq3nbn98c411-xine-lib-1.2.9/bin
patching script interpreter paths in /nix/store/hnckr7rw59jim490swa9xq3nbn98c411-xine-lib-1.2.9
/nix/store/hnckr7rw59jim490swa9xq3nbn98c411-xine-lib-1.2.9/bin/xine-config: interpreter directive changed from "/bin/sh" to "/nix/store/q1g0rl8zfmz7r371fp5p42p4acmv297d-bash-4.4-p19/bin/sh"
checking for references to /build in /nix/store/hnckr7rw59jim490swa9xq3nbn98c411-xine-lib-1.2.9...
/nix/store/hnckr7rw59jim490swa9xq3nbn98c411-xine-lib-1.2.9
```
