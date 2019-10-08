From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jikes: removing
Date: Tue, 08 Oct 2019 04:18:16 +0000
Message-ID: <70666.r298526363@nixpkgs.nixlore.dev>
In-Reply-To: <70666@nixpkgs.nixlore.dev>
References: <70666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70666#pullrequestreview-298526363
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

`nix-review` looks right

```
$ nix-env -f /home/jon/.cache/nix-review/pr-70666/nixpkgs -qaP --xml --out-path --show-trace --meta
Nothing changed
https://github.com/NixOS/nixpkgs/pull/70666
No packages were successfully build, skip nix-shell
$ git worktree prune
```

EDIT: please squash commits into one :)

Reviewed-by: jonringer <jonringer@users.noreply.github.com>
