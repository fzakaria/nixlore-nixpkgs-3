From: "kevincox" <kevincox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: runuser from utillinux doesn't work.
Date: Thu, 14 Apr 2016 19:51:32 +0000
Message-ID: <14701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14701
X-GitHub-Login: kevincox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

The runuser command from utillinux doesn't work. This is apparently a PAM issue.

Original message on the mailing list: http://lists.science.uu.nl/pipermail/nix-dev/2016-April/020180.html
### Steps to reproduce

``` sh
# runuser -ukevincox whoami
runuser: Failure setting user credentials
# echo $?
1
```
## Technical details
- System: 16.09pre79463.d88ae10 (Flounder)
- Nix version: nix-env (Nix) 1.11.2
- Nixpkgs version: 15.09.505.7adab11

---
GitHub: https://github.com/NixOS/nixpkgs/issues/14701
