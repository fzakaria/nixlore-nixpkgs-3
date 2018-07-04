From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] snowman: 2017-11-19 -> 0.1.2
Date: Wed, 04 Jul 2018 01:43:51 +0000
Message-ID: <42962.c402338572@nixpkgs.nixlore.dev>
In-Reply-To: <42962@nixpkgs.nixlore.dev>
References: <42962@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42962#issuecomment-402338572
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42962&attempt_id=34232724-be54-4b7c-a9f2-e5e9f5394f38)

Attempted: snowman

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/2wswjx5nn11avjcwffr68f24pj23b7rj-snowman-0.1.2
shrinking /nix/store/2wswjx5nn11avjcwffr68f24pj23b7rj-snowman-0.1.2/bin/snowman
shrinking /nix/store/2wswjx5nn11avjcwffr68f24pj23b7rj-snowman-0.1.2/bin/nocode
strip is /nix/store/0pjsgkxz0rp5baycq5sp2s72lrr5q9sg-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/2wswjx5nn11avjcwffr68f24pj23b7rj-snowman-0.1.2/bin
patching script interpreter paths in /nix/store/2wswjx5nn11avjcwffr68f24pj23b7rj-snowman-0.1.2
checking for references to /build in /nix/store/2wswjx5nn11avjcwffr68f24pj23b7rj-snowman-0.1.2...
postPatchMkspecs
/nix/store/2wswjx5nn11avjcwffr68f24pj23b7rj-snowman-0.1.2
```
