From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libpst: 0.6.70 -> 0.6.71
Date: Tue, 27 Feb 2018 05:58:47 +0000
Message-ID: <35796.c368756919@nixpkgs.nixlore.dev>
In-Reply-To: <35796@nixpkgs.nixlore.dev>
References: <35796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35796#issuecomment-368756919
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35796&attempt_id=15703bb7-33da-4cdc-8303-e466744dc013)

Partial log (click to expand)
```
 /nix/store/6b3jzg40vibmrjg85i46vvidyy915428-coreutils-8.29/bin/install -c -m 644 AUTHORS COPYING ChangeLog NEWS README '/nix/store/lycrkm6xzvcs8z17mzmg6rnwfzi9ig6j-libpst-0.6.71/share/doc/libpst-0.6.71'
make[2]: Leaving directory '/private/tmp/nix-build-libpst-0.6.71.drv-0/libpst-0.6.71'
make[1]: Leaving directory '/private/tmp/nix-build-libpst-0.6.71.drv-0/libpst-0.6.71'
glibPreFixupPhase
post-installation fixup
gzipping man pages under /nix/store/lycrkm6xzvcs8z17mzmg6rnwfzi9ig6j-libpst-0.6.71/share/man/
strip is /nix/store/4sdh09gmvl15cy0zb6i7mbvxh5syz206-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/lycrkm6xzvcs8z17mzmg6rnwfzi9ig6j-libpst-0.6.71/lib  /nix/store/lycrkm6xzvcs8z17mzmg6rnwfzi9ig6j-libpst-0.6.71/bin
patching script interpreter paths in /nix/store/lycrkm6xzvcs8z17mzmg6rnwfzi9ig6j-libpst-0.6.71
/nix/store/lycrkm6xzvcs8z17mzmg6rnwfzi9ig6j-libpst-0.6.71
```
