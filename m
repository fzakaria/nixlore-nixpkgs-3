From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cannot build NixOS from a Git submodule
Date: Thu, 02 Jun 2016 14:33:45 +0000
Message-ID: <15928.c223310537@nixpkgs.nixlore.dev>
In-Reply-To: <15928@nixpkgs.nixlore.dev>
References: <15928@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15928#issuecomment-223310537
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
$ ls -la ./nixpkgs/.git
-rw-r--r-- 1 ttuegel users 32 Jan 30  2015 ./nixpkgs/.git

$ cat ./nixpkgs/.git
gitdir: ../.git/modules/nixpkgs
```

The directory that `gitdir:` references _appears_ to be a genuine Git directory.
