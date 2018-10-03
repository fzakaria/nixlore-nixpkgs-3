From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fossil: 2.6 -> 2.7
Date: Wed, 03 Oct 2018 20:56:12 +0000
Message-ID: <47805.c426799567@nixpkgs.nixlore.dev>
In-Reply-To: <47805@nixpkgs.nixlore.dev>
References: <47805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47805#issuecomment-426799567
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47805&attempt_id=670fee32-4202-4056-8a3f-d55708c6d65d)

Attempted: fossil

Partial log (click to expand)
```
***** Ignored results: 6 ignored errors out of 35719 tests
***** Ignored failures: json-cap-POSTenv-name merge5-sqlite3-issue stash-1-diff stash-WY-1-CODE stash-3-2 stash-3-2-show-1
installing
mkdir -p /nix/store/qhvkc13rfvwdh6j407g6vpgbx6ph9ryb-fossil-2.7/bin
cp fossil /nix/store/qhvkc13rfvwdh6j407g6vpgbx6ph9ryb-fossil-2.7/bin
post-installation fixup
strip is /nix/store/9xjkb4xz0b5lmizij9ppxy7lkxdxhx6b-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/qhvkc13rfvwdh6j407g6vpgbx6ph9ryb-fossil-2.7/bin
patching script interpreter paths in /nix/store/qhvkc13rfvwdh6j407g6vpgbx6ph9ryb-fossil-2.7
/nix/store/qhvkc13rfvwdh6j407g6vpgbx6ph9ryb-fossil-2.7
```
