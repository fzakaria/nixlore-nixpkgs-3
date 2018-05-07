From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] unbound: 1.7.0 -> 1.7.1
Date: Mon, 07 May 2018 05:59:39 +0000
Message-ID: <40060.c386965107@nixpkgs.nixlore.dev>
In-Reply-To: <40060@nixpkgs.nixlore.dev>
References: <40060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40060#issuecomment-386965107
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40060&attempt_id=57ed393a-ab53-43f3-aabb-ce7a2010bcef)

Attempted: unbound

Partial log (click to expand)
```
strip is /nix/store/gs3j0m07sw80657l5lkkrgzgi53nh5fi-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/jwznjslsp9c9zsqgybd7r6r7wlgzi1bk-unbound-1.7.1-lib/lib
patching script interpreter paths in /nix/store/jwznjslsp9c9zsqgybd7r6r7wlgzi1bk-unbound-1.7.1-lib
checking for references to /build in /nix/store/jwznjslsp9c9zsqgybd7r6r7wlgzi1bk-unbound-1.7.1-lib...
shrinking RPATHs of ELF executables and libraries in /nix/store/l1z2air3immkrgwdkqlk6jqy7xw5n83a-unbound-1.7.1-man
gzipping man pages under /nix/store/l1z2air3immkrgwdkqlk6jqy7xw5n83a-unbound-1.7.1-man/share/man/
strip is /nix/store/gs3j0m07sw80657l5lkkrgzgi53nh5fi-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/l1z2air3immkrgwdkqlk6jqy7xw5n83a-unbound-1.7.1-man
checking for references to /build in /nix/store/l1z2air3immkrgwdkqlk6jqy7xw5n83a-unbound-1.7.1-man...
/nix/store/shwaghqpsb6bfrmjz6lyvr8c16pwnzkp-unbound-1.7.1
```
