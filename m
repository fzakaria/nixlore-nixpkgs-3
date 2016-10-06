From: "langston-barrett" <langston-barrett@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: mpw segfaults
Date: Thu, 06 Oct 2016 02:10:34 +0000
Message-ID: <19280@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/19280
X-GitHub-Login: langston-barrett
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

When I run `mpw`, it segfaults!

dmesg:

```
[137483.894693] mpw[22067]: segfault at 8 ip 000000000040727b sp 00007fff182659e0 error 4 in mpw[400000+a000]
[137582.376629] mpw[24286]: segfault at 0 ip 000000000040727b sp 00007ffc5dc462c0 error 4 in mpw[400000+a000]
```
### Steps to reproduce
1. Install mpw
2. Run it
3. Feed it some made up information
4. Watch it segfault
## Technical details
- System: 17.03.git.241de40 (Gorilla)
- Nixpkgs version: same

---
GitHub: https://github.com/NixOS/nixpkgs/issues/19280
