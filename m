From: "werner291" <werner291@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: git drops nix store paths into git hook shebangs, breaking them on GC
Date: Sun, 02 Feb 2020 13:34:56 +0000
Message-ID: <54550.c581136221@nixpkgs.nixlore.dev>
In-Reply-To: <54550@nixpkgs.nixlore.dev>
References: <54550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/54550#issuecomment-581136221
X-GitHub-Login: werner291
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Actually, might not be the same issue, my shebang line is intact.

```
head -n1 .git/hooks/prepare-commit-msg
#!/bin/bash
```
