From: "langston-barrett" <langston-barrett@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Update Dropbox
Date: Wed, 14 Sep 2016 19:41:33 +0000
Message-ID: <18601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18601
X-GitHub-Login: langston-barrett
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Our version of Dropbox will stop working in 13 days!

```
$ dropbox status
You're using an old version of Dropbox. Please update within the next 13 days to continue using Dropbox.

https://www.dropbox.com/downloading?from_client=True
Upgrading Dropbox...
```
### Steps to reproduce

```
dropbox status
```
## Technical details
- System: 17.03.git.8d8f57d (Gorilla)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/18601
