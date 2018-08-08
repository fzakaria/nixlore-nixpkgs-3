From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] restic: 0.9.1 -> 0.9.2
Date: Wed, 08 Aug 2018 09:47:41 +0000
Message-ID: <44692.c411350299@nixpkgs.nixlore.dev>
In-Reply-To: <44692@nixpkgs.nixlore.dev>
References: <44692@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44692#issuecomment-411350299
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44692&attempt_id=d2f5d5eb-0c70-43a3-a8b6-36292ba75347)

Attempted: restic

Partial log (click to expand)
```
shrinking /nix/store/7hf713jv96lfbb9vkl03v9z5f6wli53b-restic-0.9.2-bin/bin/restic
cannot find section .dynamic
gzipping man pages under /nix/store/7hf713jv96lfbb9vkl03v9z5f6wli53b-restic-0.9.2-bin/share/man/
strip is /nix/store/1hi76hr87bd1y1q1qjk0lv8nmcjip1c8-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/7hf713jv96lfbb9vkl03v9z5f6wli53b-restic-0.9.2-bin/bin
patching script interpreter paths in /nix/store/7hf713jv96lfbb9vkl03v9z5f6wli53b-restic-0.9.2-bin
checking for references to /build in /nix/store/7hf713jv96lfbb9vkl03v9z5f6wli53b-restic-0.9.2-bin...
cannot find section .dynamic
strip is /nix/store/1hi76hr87bd1y1q1qjk0lv8nmcjip1c8-binutils-2.30/bin/strip
/nix/store/7hf713jv96lfbb9vkl03v9z5f6wli53b-restic-0.9.2-bin
```
