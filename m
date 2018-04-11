From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lr: 1.2 -> 1.3
Date: Wed, 11 Apr 2018 00:42:22 +0000
Message-ID: <38714.c380290637@nixpkgs.nixlore.dev>
In-Reply-To: <38714@nixpkgs.nixlore.dev>
References: <38714@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38714#issuecomment-380290637
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38714&attempt_id=16502c8e-c280-42d7-a973-7e2ebb802d13)

Attempted: lr

Partial log (click to expand)
```
mkdir -p /nix/store/kackhk02ql7ykzxafzys3mgawkxgm9is-lr-1.3/bin /nix/store/kackhk02ql7ykzxafzys3mgawkxgm9is-lr-1.3/share/man/man1 /nix/store/kackhk02ql7ykzxafzys3mgawkxgm9is-lr-1.3/share/zsh/site-functions
install -m0755 lr /nix/store/kackhk02ql7ykzxafzys3mgawkxgm9is-lr-1.3/bin
install -m0644 lr.1 /nix/store/kackhk02ql7ykzxafzys3mgawkxgm9is-lr-1.3/share/man/man1
install -m0644 _lr /nix/store/kackhk02ql7ykzxafzys3mgawkxgm9is-lr-1.3/share/zsh/site-functions
post-installation fixup
gzipping man pages under /nix/store/kackhk02ql7ykzxafzys3mgawkxgm9is-lr-1.3/share/man/
strip is /nix/store/0fzpxnsanc02i4jsb1yhchjp4p62b2n3-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/kackhk02ql7ykzxafzys3mgawkxgm9is-lr-1.3/bin
patching script interpreter paths in /nix/store/kackhk02ql7ykzxafzys3mgawkxgm9is-lr-1.3
/nix/store/kackhk02ql7ykzxafzys3mgawkxgm9is-lr-1.3
```
