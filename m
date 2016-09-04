From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] texlive: 2015 -> 2016
Date: Sun, 04 Sep 2016 10:14:24 +0000
Message-ID: <16391.c244594436@nixpkgs.nixlore.dev>
In-Reply-To: <16391@nixpkgs.nixlore.dev>
References: <16391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16391#issuecomment-244594436
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jokogr: I don't remember the issues exactly; there weren't many and they're drowned by many reports of mismatching hashes :-/

Rebasing/picking this PR is no good; better use merge instead, as that's conflict-less with current master.

```
$ git pull --no-rebase git://github.com/NixOS/nixpkgs.git refs/pull/16391/head
```
