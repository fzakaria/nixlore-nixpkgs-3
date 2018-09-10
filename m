From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openbsm: fix linux build
Date: Mon, 10 Sep 2018 11:18:31 +0000
Message-ID: <46475.c419878913@nixpkgs.nixlore.dev>
In-Reply-To: <46475@nixpkgs.nixlore.dev>
References: <46475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46475#issuecomment-419878913
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46475&attempt_id=e3703b41-392d-42fe-a7ae-e4c865651ebf)

Attempted: openbsm

Partial log (click to expand)
```
shrinking /nix/store/65msy3qq199f18ridh1kah9s6wlqrcwv-openbsm-1.1/sbin/auditreduce
shrinking /nix/store/65msy3qq199f18ridh1kah9s6wlqrcwv-openbsm-1.1/sbin/auditfilterd
shrinking /nix/store/65msy3qq199f18ridh1kah9s6wlqrcwv-openbsm-1.1/lib/libbsm.so.0.0.0
shrinking /nix/store/65msy3qq199f18ridh1kah9s6wlqrcwv-openbsm-1.1/lib/auditfilter_noop.so.0.0.0
gzipping man pages under /nix/store/65msy3qq199f18ridh1kah9s6wlqrcwv-openbsm-1.1/share/man/
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/65msy3qq199f18ridh1kah9s6wlqrcwv-openbsm-1.1/lib  /nix/store/65msy3qq199f18ridh1kah9s6wlqrcwv-openbsm-1.1/sbin
patching script interpreter paths in /nix/store/65msy3qq199f18ridh1kah9s6wlqrcwv-openbsm-1.1
checking for references to /build in /nix/store/65msy3qq199f18ridh1kah9s6wlqrcwv-openbsm-1.1...
moving /nix/store/65msy3qq199f18ridh1kah9s6wlqrcwv-openbsm-1.1/sbin/* to /nix/store/65msy3qq199f18ridh1kah9s6wlqrcwv-openbsm-1.1/bin
```
