From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Autoexpect can't find package Expect
Date: Tue, 11 Nov 2014 11:13:45 +0000
Message-ID: <4935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/4935
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Invoking `autoexpect` is producing the following error message:

```
can't find package Expect
    while executing
"package require Expect"
    (file "/run/current-system/sw/bin/autoexpect" line 6)
```

`autoexpect` is part of the package `expect` so it's just failing to locate it.

I'm running on NixOS Unstable.

```
NAME=NixOS
ID=nixos
VERSION="14.11pre52020.7bc3005 (Caterpillar)"
VERSION_ID="14.11pre52020.7bc3005"
PRETTY_NAME="NixOS 14.11pre52020.7bc3005 (Caterpillar)"
HOME_URL="http://nixos.org/"
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/4935
