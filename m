From: "ORESoftware" <ORESoftware@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: How to install latest version of aws-cli?
Date: Thu, 22 Aug 2019 18:58:49 +0000
Message-ID: <67285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/67285
X-GitHub-Login: ORESoftware
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am having trouble installing the latest version of aws-cli

after installing with `nix-env -i awscli` the problem is that aws is still pointing to the old install:

```
[root@ip-172-31-0-27:~/.nix-profile/bin]# readlink aws
/nix/store/a2cx0hyg40ifcxyl33bgd6r5lic5xqj5-aws-1.75/bin/aws
```

that's an old version

---
GitHub: https://github.com/NixOS/nixpkgs/issues/67285
