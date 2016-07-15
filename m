From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] wikicurses: init at 1.3
Date: Fri, 15 Jul 2016 10:35:23 +0000
Message-ID: <16916.c232918719@nixpkgs.nixlore.dev>
In-Reply-To: <16916@nixpkgs.nixlore.dev>
References: <16916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16916#issuecomment-232918719
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't know why you would get that error. It fails here with

```
$ nix-shell -p wikicurses -I nixpkgs=.
error: beautifulsoup-3.2.1 not supported for interpreter python3.5m
```

You need to use `beautifulsoup4` instead of `beautifulsoup`
