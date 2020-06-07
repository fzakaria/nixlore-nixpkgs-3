From: "neilmayhew" <neilmayhew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: epkowa doesn't recognize x770 USB scanner
Date: Sun, 07 Jun 2020 18:32:56 +0000
Message-ID: <88732.c640260499@nixpkgs.nixlore.dev>
In-Reply-To: <88732@nixpkgs.nixlore.dev>
References: <88732@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/88732#issuecomment-640260499
X-GitHub-Login: neilmayhew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's been merged into `master` but not into `release/nixos-20.03`:

```shellsession
$ git merge-base origin/release-20.03 e22eb2d7b5078f78655e478dcee3a8298821edf3
7c0d3f6f70c7a55e8c988e9d6882820b9d26171d
$ git merge-base origin/master e22eb2d7b5078f78655e478dcee3a8298821edf3
e22eb2d7b5078f78655e478dcee3a8298821edf3
```

I'm reopening because I think it's important that this gets into 20.03.
