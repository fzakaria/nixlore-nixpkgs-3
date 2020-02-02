From: "werner291" <werner291@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: git drops nix store paths into git hook shebangs, breaking them on GC
Date: Sun, 02 Feb 2020 13:29:31 +0000
Message-ID: <54550.c581135742@nixpkgs.nixlore.dev>
In-Reply-To: <54550@nixpkgs.nixlore.dev>
References: <54550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/54550#issuecomment-581135742
X-GitHub-Login: werner291
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Have what appears to be the same issue: 

```
$ git commit 
fatal: cannot run .git/hooks/prepare-commit-msg: No such file or directory
```
In my case, it happened when I added a timetracing plugin to IntelliJ that annotates commit messages.
