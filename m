From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] imapfilter: 2.6.11 -> 2.6.12
Date: Tue, 16 Oct 2018 04:13:29 +0000
Message-ID: <48504.c430094840@nixpkgs.nixlore.dev>
In-Reply-To: <48504@nixpkgs.nixlore.dev>
References: <48504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48504#issuecomment-430094840
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48504&attempt_id=64c9b2aa-1b43-454d-86c6-b545f0b04fe0)

Attempted: imapfilter

Partial log (click to expand)
```
cp -f ../doc/imapfilter_config.5 /nix/store/9zf7nc8019xv2q9d9qz842pvwim7lc8h-imapfilter-2.6.12/man/man5 && \
chmod 0644 /nix/store/9zf7nc8019xv2q9d9qz842pvwim7lc8h-imapfilter-2.6.12/man/man5/imapfilter_config.5
make[1]: Leaving directory '/private/tmp/nix-build-imapfilter-2.6.12.drv-0/source/src'
post-installation fixup
moving /nix/store/9zf7nc8019xv2q9d9qz842pvwim7lc8h-imapfilter-2.6.12/man to /nix/store/9zf7nc8019xv2q9d9qz842pvwim7lc8h-imapfilter-2.6.12/share/man
gzipping man pages under /nix/store/9zf7nc8019xv2q9d9qz842pvwim7lc8h-imapfilter-2.6.12/share/man/
strip is /nix/store/53nysl8bqwxihwzs1pgwka20nf8mbvlp-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/9zf7nc8019xv2q9d9qz842pvwim7lc8h-imapfilter-2.6.12/bin
patching script interpreter paths in /nix/store/9zf7nc8019xv2q9d9qz842pvwim7lc8h-imapfilter-2.6.12
/nix/store/9zf7nc8019xv2q9d9qz842pvwim7lc8h-imapfilter-2.6.12
```
