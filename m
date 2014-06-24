From: "tailhook" <tailhook@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Print output of `git describe` in `nix-prefetch-git`
Date: Tue, 24 Jun 2014 22:16:08 +0000
Message-ID: <3073@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3073
X-GitHub-Login: tailhook
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The output is like this:

```
Switched to a new branch 'fetchgit'
git revision is 942100b2fe5ebf57a908171c071f7bd343106c5c
git human-readable version is v0.6.2-10-g942100b
```

I hope it will help make git-packages' version much nicer

---
GitHub: https://github.com/NixOS/nixpkgs/pull/3073
base-commit: 41f5e0121c0a76bf234db1285a02996f9a1a677c
