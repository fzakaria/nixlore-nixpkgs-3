From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aws-adfs: 1.21.2 -> 1.24.3
Date: Thu, 02 Apr 2020 00:45:24 +0000
Message-ID: <84058.c607558969@nixpkgs.nixlore.dev>
In-Reply-To: <84058@nixpkgs.nixlore.dev>
References: <84058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84058#issuecomment-607558969
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> just a note that ofborg is currently down but will be back up shortly

nixpkgs-review will do a full evaluation, and another with `--meta` enabled

```
$ nix-env -f /home/jon/.cache/nixpkgs-review/pr-84061-1/nixpkgs -qaP --xml --out-path --show-trace
$ git merge --no-commit 7d328725a9abcc9c0ea263549d0f3b01ee6a129c
Automatic merge went well; stopped before committing as requested
$ nix-env -f /home/jon/.cache/nixpkgs-review/pr-84061-1/nixpkgs -qaP --xml --out-path --show-trace --meta
```

I don't think it's quite the same as to what ofborg does, but major breakages should be caught
