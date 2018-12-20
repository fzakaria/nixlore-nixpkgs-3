From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] geoclue2: correct sysconfdir
Date: Thu, 20 Dec 2018 21:15:41 +0000
Message-ID: <52592@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52592
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
Fix #52512

###### Things done

I've rebuilt my system with this commit and I no longer see:
```
 Failed to load configuration file 'etc/geoclue/geoclue.conf': No such file or directory
```
in the output of `systemctl status geoclue`.

---
cc @jtojnar @dtzWill

---
GitHub: https://github.com/NixOS/nixpkgs/pull/52592
base-commit: 2130e97de3a08f26b189ec1361903bd2630cb19f
