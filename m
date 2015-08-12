From: "j-keck" <j-keck@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] sbt: 0.13.8 -> 0.13.9
Date: Wed, 12 Aug 2015 06:16:38 +0000
Message-ID: <9213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9213
X-GitHub-Login: j-keck
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

tested locally:

```
[j@nixos32:~/prj/github/nixpkgs]$ nix-env -i sbt -f . && sbt sbt-version
installing ‘sbt-0.13.9’
[info] Set current project to nixpkgs (in build file:/home/j/prj/github/nixpkgs/)
[info] 0.13.9

[j@nixos32:~/prj/github/nixpkgs]$ 
```

---
GitHub: https://github.com/NixOS/nixpkgs/pull/9213
base-commit: 0a33842ea39ab4231462d0310a5bd69b76b48973
