From: "tomberek" <tomberek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ly: 0.2.1 -> 0.5.0
Date: Wed, 24 Feb 2021 04:49:14 +0000
Message-ID: <84408.c784758341@nixpkgs.nixlore.dev>
In-Reply-To: <84408@nixpkgs.nixlore.dev>
References: <84408@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84408#issuecomment-784758341
X-GitHub-Login: tomberek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Rebased onto master, but still had git errors:
```
Switched to a new branch 'fetchgit'
Submodule 'sub/argoat' (https://github.com/cylgom/argoat.git) registered for path 'sub/argoat'
Submodule 'sub/configator' (https://github.com/cylgom/configator.git) registered for path 'sub/configator'
Submodule 'sub/ctypes' (https://github.com/cylgom/ctypes.git) registered for path 'sub/ctypes'
Submodule 'sub/dragonfail' (https://github.com/cylgom/dragonfail.git) registered for path 'sub/dragonfail'
Submodule 'sub/termbox_next' (https://github.com/cylgom/termbox_next.git) registered for path 'sub/termbox_next'
Initialized empty Git repository in /nix/store/ax1snc4wgqv5f8s7yyswyxpgy8jiww7f-ly/sub/argoat/.git/
remote: Enumerating objects: 30, done.
remote: Counting objects: 100% (30/30), done.
remote: Compressing objects: 100% (28/28), done.
remote: Total 110 (delta 1), reused 30 (delta 1), pack-reused 80
Receiving objects: 100% (110/110), 58.52 KiB | 1.95 MiB/s, done.
Resolving deltas: 100% (39/39), done.
From https://github.com/cylgom/argoat
 * [new branch]      master     -> origin/master
 * [new tag]         v0.1.0     -> v0.1.0
fatal: git cat-file: could not get object info
Unrecognized git object type:
Unable to checkout 36c41f09ecc2a10c9acf35e4194e08b6fa10cf45 from https://github.com/cylgom/argoat.git.
```
