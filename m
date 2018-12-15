From: "rasendubi" <rasendubi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: python3Packages.scrapy is broken
Date: Sat, 15 Dec 2018 13:54:39 +0000
Message-ID: <52229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/52229
X-GitHub-Login: rasendubi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

python3Packages.scrapy fails to build on master. First failing commit is 
5db047243c92c92bfdbfe0933cedf49e5ec63120. 

### Steps to reproduce

```
nix-build -A python3Packages.scrapy
```

## Technical details

 - system: `"x86_64-linux"`
 - host os: `Linux 4.19.4, NixOS, 19.03.git.3a393eecafb (Koi)`
 - multi-user?: `yes`
 - sandbox: `relaxed`
 - version: `nix-env (Nix) 2.1.3`
 - nixpkgs: `/home/rasen/dotfiles/channels/nixpkgs`


/cc @FRidh

---
GitHub: https://github.com/NixOS/nixpkgs/issues/52229
