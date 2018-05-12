From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rtl-sdr: 0.5.3 -> 0.5.4
Date: Sat, 12 May 2018 21:36:02 +0000
Message-ID: <40398.c388584706@nixpkgs.nixlore.dev>
In-Reply-To: <40398@nixpkgs.nixlore.dev>
References: <40398@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40398#issuecomment-388584706
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40398&attempt_id=d7f90d9d-9d2d-41c8-9e6c-c6eac4d2bfcf)

Attempted: rtl-sdr

Partial log (click to expand)
```
shrinking /nix/store/n8p8hpmsf8xwpsvppcmbj90r496rnbwq-rtl-sdr-0.5.4/bin/rtl_fm
shrinking /nix/store/n8p8hpmsf8xwpsvppcmbj90r496rnbwq-rtl-sdr-0.5.4/bin/rtl_test
shrinking /nix/store/n8p8hpmsf8xwpsvppcmbj90r496rnbwq-rtl-sdr-0.5.4/bin/rtl_tcp
shrinking /nix/store/n8p8hpmsf8xwpsvppcmbj90r496rnbwq-rtl-sdr-0.5.4/bin/rtl_sdr
shrinking /nix/store/n8p8hpmsf8xwpsvppcmbj90r496rnbwq-rtl-sdr-0.5.4/lib/librtlsdr.so.0.5.4
strip is /nix/store/gp7fylxwn18b7pl2c18ks89hsiaxyfvf-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/n8p8hpmsf8xwpsvppcmbj90r496rnbwq-rtl-sdr-0.5.4/lib  /nix/store/n8p8hpmsf8xwpsvppcmbj90r496rnbwq-rtl-sdr-0.5.4/bin
patching script interpreter paths in /nix/store/n8p8hpmsf8xwpsvppcmbj90r496rnbwq-rtl-sdr-0.5.4
checking for references to /build in /nix/store/n8p8hpmsf8xwpsvppcmbj90r496rnbwq-rtl-sdr-0.5.4...
/nix/store/n8p8hpmsf8xwpsvppcmbj90r496rnbwq-rtl-sdr-0.5.4
```
