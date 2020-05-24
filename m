From: "asbachb" <asbachb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postfix: 3.4.10 -> 3.4.12
Date: Sun, 24 May 2020 23:49:10 +0000
Message-ID: <88835.c633318206@nixpkgs.nixlore.dev>
In-Reply-To: <88835@nixpkgs.nixlore.dev>
References: <88835@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88835#issuecomment-633318206
X-GitHub-Login: asbachb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
 asbachb@nixos  ~/dev/src/nix/nixpkgs   update-postfix-3.4.12  nix-shell -p nixpkgs-review --run "nixpkgs-review wip"
these paths will be fetched (0.03 MiB download, 0.13 MiB unpacked):
  /nix/store/gwhk0z7brxyl0sn8gl44rlsyf0n1xhx9-nixpkgs-review-2.3.1
copying path '/nix/store/gwhk0z7brxyl0sn8gl44rlsyf0n1xhx9-nixpkgs-review-2.3.1' from 'https://cache.nixos.org'...
$ git -c fetch.prune=false fetch --force https://github.com/NixOS/nixpkgs master:refs/nixpkgs-review/0
remote: Enumerating objects: 29, done.
remote: Counting objects: 100% (29/29), done.
remote: Compressing objects: 100% (10/10), done.
remote: Total 33 (delta 19), reused 21 (delta 19), pack-reused 4
Unpacking objects: 100% (33/33), 22.14 KiB | 527.00 KiB/s, done.
From https://github.com/NixOS/nixpkgs
   65d4935c0d0..4c1bab50578  master     -> refs/nixpkgs-review/0
$ git worktree add /home/asbachb/.cache/nixpkgs-review/rev-ae7b57c8cad5e7efa147eb2f1099985b49ab3e5c-dirty/nixpkgs 4c1bab5057835cb547250238db44433135c5fdc6
Preparing worktree (detached HEAD 4c1bab50578)
Updating files: 100% (21767/21767), done.
HEAD is now at 4c1bab50578 sleepyhead: use qt5.makeDerivation and fix for Darwin (#88806)
$ nix-env -f /home/asbachb/.cache/nixpkgs-review/rev-ae7b57c8cad5e7efa147eb2f1099985b49ab3e5c-dirty/nixpkgs -qaP --xml --out-path --show-trace
No diff detected, stopping review...
$ git worktree prune
```
