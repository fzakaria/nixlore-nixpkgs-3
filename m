From: "mkocha2" <mkocha2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Segfault in kactivitymanage
Date: Tue, 24 Oct 2017 10:12:00 +0000
Message-ID: <30755@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/30755
X-GitHub-Login: mkocha2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
```
kactivitymanage[1489]: segfault at 7f5f38019670 ip 00007f5f380349d1 sp 00007ffd1b39d9b8 error 4 in libQt5Sql.so.5.6.2[7f5f3801b000+48000]
```

### Steps to reproduce
Unknown, but possibly tried to log out. It is the last entry when executing `dmesg`.

## Technical details
* System:17.03.1904.09b9f7e7c4 (Gorilla)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/30755
