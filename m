From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix-prefetch-git: output base32 hash so output matches nix-build errors
Date: Mon, 22 Feb 2016 17:17:41 +0000
Message-ID: <13369.c187275577@nixpkgs.nixlore.dev>
In-Reply-To: <13369@nixpkgs.nixlore.dev>
References: <13369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13369#issuecomment-187275577
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Output:

```
$ nix-prefetch-git https://github.com/rust-lang/rust 
Initialized empty Git repository in /run/user/1000/git-checkout-tmp-DNZScQYw/git-export/.git/
remote: Counting objects: 7657, done.
remote: Compressing objects: 100% (6819/6819), done.
remote: Total 7657 (delta 4115), reused 1743 (delta 801), pack-reused 0
Receiving objects: 100% (7657/7657), 6.95 MiB | 6.16 MiB/s, done.
Resolving deltas: 100% (4115/4115), done.
From https://github.com/rust-lang/rust
 * branch            HEAD       -> FETCH_HEAD
Switched to a new branch 'fetchgit'
git revision is 98a59cf57e02b6e6a5a3bd74eb47b1422eaacc53
git human-readable version is -- none --
Commit date is 2016-02-22 07:08:25 +0000
removing `.git'...
hash is 1rikvi43h4kvi8wk323bgf5k0rmv2clm88wxyip339nsll66yiga
path is /nix/store/ri26lwkp6mp12jpqjl5f4mp6j97xpf10-git-export
1rikvi43h4kvi8wk323bgf5k0rmv2clm88wxyip339nsll66yiga

```
