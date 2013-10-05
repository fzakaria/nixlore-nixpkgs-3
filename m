From: "aristidb" <aristidb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Let rsnapshot use /etc/rsnapshot.conf as configuration instead of non-existent ${rsnapshot}/etc/rsnapshot.conf
Date: Sat, 05 Oct 2013 17:45:59 +0000
Message-ID: <1045@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1045
X-GitHub-Login: aristidb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This allows using it just like:

```
rsnapshot du
```

if you use NixOS's environment.etc to put the configuration in /etc/rsnapshot.conf.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/1045
base-commit: 38a20082cd54a4c455192f494fe95af6382cf987
