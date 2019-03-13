From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: sqlite manager doesn't contain sqlite
Date: Wed, 13 Mar 2019 09:39:19 +0000
Message-ID: <57564@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/57564
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

sqlite manager doesn't contain sqlite :s 
```
nix run nixos-unstable.sqliteman
$ sqliteman
Checking for  sqlite3 : 
Sqlite3 executable '%1' is not found in your path. Some features will be disabled. 
Checking for Qt version:  4.8.7 
Initial DB:  "" 
QFileSystemWatcher::removePaths: list is empty
QFileSystemWatcher::removePaths: list is empty
```
I think it's strange, any reason why not ? @eikek 
## Technical details

 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.70, NixOS, 19.09.git.15b2ad5 (Loris)`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/57564
