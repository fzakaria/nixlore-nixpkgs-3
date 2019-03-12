From: "dubiouscript" <dubiouscript@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: $ guake: [ERROR] Unable to start Guake, missing mandatory dependency: Vte
Date: Tue, 12 Mar 2019 07:44:20 +0000
Message-ID: <57494@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/57494
X-GitHub-Login: dubiouscript
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

non nixos nixpkgs guake 

as in the title : Unable to start Guake, missing mandatory dependency: Vte


### Steps to reproduce
```
$ nix-env -iA nixpkgs.guake 
installing 'guake-3.4.0'
these paths will be fetched (50.98 MiB download, 236.29 MiB unpacked):
......
$ guake 
[ERROR] Unable to start Guake, missing mandatory dependency: Vte >= 0.42

$ nix-env -iA nixpkgs.vte
installing 'vte-0.54.3' 
these paths will be fetched (9.98 MiB download, 37.79 MiB unpacked):

$ guake 
[ERROR] Unable to start Guake, missing mandatory dependency: Vte >= 0.42
```
WTF ??
https://github.com/NixOS/nixpkgs/issues?utf8=%E2%9C%93&q=is%3Aissue+guake

---
GitHub: https://github.com/NixOS/nixpkgs/issues/57494
