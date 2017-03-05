From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python-PyQt: 5.6 -> 5.8
Date: Sun, 05 Mar 2017 02:53:22 +0000
Message-ID: <23485.c284201148@nixpkgs.nixlore.dev>
In-Reply-To: <23485@nixpkgs.nixlore.dev>
References: <23485@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23485#issuecomment-284201148
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Please run ```nox-review wip``` against this (I'm sure @FRidh will otherwise ask you to)...

```wip``` works against your working tree and as you have already committed the change, the way to invoke nox-review is as follows:

```sh
nox-review wip --against HEAD~2
```

The number 2 is because you have to go 2 commits back.
