From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/modules/tasks/filesystems.nix: Skip bindfs FS check
Date: Thu, 06 Apr 2017 00:43:56 +0000
Message-ID: <24657.c292037300@nixpkgs.nixlore.dev>
In-Reply-To: <24657@nixpkgs.nixlore.dev>
References: <24657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24657#issuecomment-292037300
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, you have two commits now. It should be possible to combine them with

```
git reset HEAD~1
git add  nixos/modules/tasks/filesystems.nix
git commit --amend
```

though it will drop your extended message on the first command.

Otherwise use `git rebase --interactive`.
