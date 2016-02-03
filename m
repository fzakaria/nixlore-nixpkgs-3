From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos docs: show references to packages (version 2)
Date: Wed, 03 Feb 2016 12:37:56 +0000
Message-ID: <12796.c179201244@nixpkgs.nixlore.dev>
In-Reply-To: <12796@nixpkgs.nixlore.dev>
References: <12796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12796#issuecomment-179201244
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried to measure performance by `$ time nixos-rebuild dry-run` on my working notebook config, and I see no noticeable change except for using additional 1-2 MB RAM.  Typical measurements before and after:

```
1.96user 0.26system 0:02.78elapsed 80%CPU (0avgtext+0avgdata 269764maxresident)k
32inputs+8outputs (4major+73199minor)pagefaults 0swaps
```

```
1.99user 0.20system 0:02.94elapsed 74%CPU (0avgtext+0avgdata 271080maxresident)k
1664inputs+8outputs (5major+73572minor)pagefaults 0swaps
```
