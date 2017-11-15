From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnupg: 2.2.1 -> 2.2.2
Date: Wed, 15 Nov 2017 15:40:55 +0000
Message-ID: <31360.r76826076@nixpkgs.nixlore.dev>
In-Reply-To: <31360@nixpkgs.nixlore.dev>
References: <31360@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31360#pullrequestreview-76826076
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Success for system: x86_64-linux

```
shrinking /nix/store/kgzncnghz1ym4a1rprnsg9ky61i0xssr-gnupg-2.2.2/libexec/scdaemon
shrinking /nix/store/kgzncnghz1ym4a1rprnsg9ky61i0xssr-gnupg-2.2.2/libexec/gpg-wks-client
gzipping man pages under /nix/store/kgzncnghz1ym4a1rprnsg9ky61i0xssr-gnupg-2.2.2/share/man/
stripping (with flags -S) in /nix/store/kgzncnghz1ym4a1rprnsg9ky61i0xssr-gnupg-2.2.2/lib  /nix/store/kgzncnghz1ym4a1rprnsg9ky61i0xssr-gnupg-2.2.2/libexec  /nix/store/kgzncnghz1ym4a1rprnsg9ky61i0xssr-gnupg-2.2.2/bin  /nix/store/kgzncnghz1ym4a1rprnsg9ky61i0xssr-gnupg-2.2.2/sbin 
patching script interpreter paths in /nix/store/kgzncnghz1ym4a1rprnsg9ky61i0xssr-gnupg-2.2.2
/nix/store/kgzncnghz1ym4a1rprnsg9ky61i0xssr-gnupg-2.2.2/sbin/addgnupghome: interpreter directive changed from "/bin/sh" to "/nix/store/4ada72n7785wwazv42fhsnxjvilaa3aj-bash-4.4-p12/bin/sh"
/nix/store/kgzncnghz1ym4a1rprnsg9ky61i0xssr-gnupg-2.2.2/sbin/applygnupgdefaults: interpreter directive changed from "/bin/sh" to "/nix/store/4ada72n7785wwazv42fhsnxjvilaa3aj-bash-4.4-p12/bin/sh"
checking for references to /tmp/nix-build-gnupg-2.2.2.drv-0 in /nix/store/kgzncnghz1ym4a1rprnsg9ky61i0xssr-gnupg-2.2.2...
moving /nix/store/kgzncnghz1ym4a1rprnsg9ky61i0xssr-gnupg-2.2.2/sbin/* to /nix/store/kgzncnghz1ym4a1rprnsg9ky61i0xssr-gnupg-2.2.2/bin
/nix/store/kgzncnghz1ym4a1rprnsg9ky61i0xssr-gnupg-2.2.2
```

Reviewed-by: GrahamcOfBorg <GrahamcOfBorg@users.noreply.github.com>
