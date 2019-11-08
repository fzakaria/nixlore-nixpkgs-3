From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gitlab: 12.4.1 -> 12.4.2
Date: Fri, 08 Nov 2019 14:15:59 +0000
Message-ID: <72894.c551843690@nixpkgs.nixlore.dev>
In-Reply-To: <72894@nixpkgs.nixlore.dev>
References: <72894@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72894#issuecomment-551843690
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`pkgsi686Linux.gitaly` still fails btw:

```
# github.com/libgit2/git2go
go/src/github.com/libgit2/git2go/diff.go:441:2: constant 2147483648 overflows DiffOptionsFlag
```
