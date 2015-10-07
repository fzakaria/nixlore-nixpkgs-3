From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] vim: use example vimrc as default, fixes #10233
Date: Wed, 07 Oct 2015 20:40:30 +0000
Message-ID: <10278@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10278
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

works on NixOS x86_64.

```
$ vim -V
[...]
Lesen von $VIM/vimrc beendet
```

maybe there is a more elegant way where you don't have to change `.../vim74/...` on updates, but it fixes the problem for now.

cc @lovek323 @edolstra

---
GitHub: https://github.com/NixOS/nixpkgs/pull/10278
base-commit: b4603f8275a4e5ec58cc188901da98aeae323d8a
