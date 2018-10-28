From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] todoman: 3.4.0 -> 3.4.1
Date: Sun, 28 Oct 2018 22:35:56 +0000
Message-ID: <49277.c433748364@nixpkgs.nixlore.dev>
In-Reply-To: <49277@nixpkgs.nixlore.dev>
References: <49277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49277#issuecomment-433748364
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49277&attempt_id=7bea8b4c-0b47-4a17-913f-d28024d0fdcf)

Attempted: todoman

Partial log (click to expand)
```
installing
/build/todoman-3.4.1/dist /build/todoman-3.4.1
Processing ./todoman-3.4.1-py3-none-any.whl
Requirement already satisfied: atomicwrites in /nix/store/h6r8w8xbbgma3dk1iykd0k95vv05mg3b-python3.6-atomicwrites-1.1.5/lib/python3.6/site-packages (from todoman==3.4.1) (1.1.5)
Requirement already satisfied: urwid in /nix/store/zr9x0536mdv8km9sj2qwvinjsqibvkaa-python3.6-urwid-1.3.1/lib/python3.6/site-packages (from todoman==3.4.1) (1.3.1)
Collecting icalendar>=4.0.3 (from todoman==3.4.1)
  Could not find a version that satisfies the requirement icalendar>=4.0.3 (from todoman==3.4.1) (from versions: )
No matching distribution found for icalendar>=4.0.3 (from todoman==3.4.1)
builder for '/nix/store/ja8lbj003wprvkb8y7m21c6b106dwq3a-todoman-3.4.1.drv' failed with exit code 1
error: build of '/nix/store/ja8lbj003wprvkb8y7m21c6b106dwq3a-todoman-3.4.1.drv' failed
```
