From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] di: 4.46 -> 4.47
Date: Fri, 17 Aug 2018 12:46:46 +0000
Message-ID: <45252.c413854370@nixpkgs.nixlore.dev>
In-Reply-To: <45252@nixpkgs.nixlore.dev>
References: <45252@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45252#issuecomment-413854370
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45252&attempt_id=a3d84d2c-c5f1-4ea6-9cc1-922e7af3183f)

Attempted: di

Partial log (click to expand)
```
test -d /nix/store/ksm5hdr57f8xva4wp9x0mda3qn2nn02f-di-4.47/share/man/man1 || mkdir -p /nix/store/ksm5hdr57f8xva4wp9x0mda3qn2nn02f-di-4.47/share/man/man1
cp -f di.1 /nix/store/ksm5hdr57f8xva4wp9x0mda3qn2nn02f-di-4.47/share/man/man1/di.1
chmod 644 /nix/store/ksm5hdr57f8xva4wp9x0mda3qn2nn02f-di-4.47/share/man/man1/di.1
make[1]: Leaving directory '/private/tmp/nix-build-di-4.47.drv-0/di-4.47'
post-installation fixup
gzipping man pages under /nix/store/ksm5hdr57f8xva4wp9x0mda3qn2nn02f-di-4.47/share/man/
strip is /nix/store/251fvx4mx9q4zarbca5cciasmn66p668-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/ksm5hdr57f8xva4wp9x0mda3qn2nn02f-di-4.47/bin
patching script interpreter paths in /nix/store/ksm5hdr57f8xva4wp9x0mda3qn2nn02f-di-4.47
/nix/store/ksm5hdr57f8xva4wp9x0mda3qn2nn02f-di-4.47
```
