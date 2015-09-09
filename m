From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?=E2=80=98openjdk-8u60b24=E2=80=99_upgrades_to_=E2=80=98openjdk-?= =?utf-8?q?8u60b24-bootstrap.tar.xz=E2=80=99?=
Date: Wed, 09 Sep 2015 09:22:04 +0000
Message-ID: <9743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9743
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When performing a:

```
nix-env --upgrade
```

the package 'openjdk-8u60b24' upgrades to a different package, 'openjdk-8u60b24-bootstrap.tar.xz', which is a different package.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/9743
