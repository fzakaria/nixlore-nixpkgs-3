From: "retrry" <retrry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: KDE5 version of kmix is missing
Date: Thu, 10 Dec 2015 13:11:26 +0000
Message-ID: <11598@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11598
X-GitHub-Login: retrry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm trying to upgrade my system, but Nix can't find kde5 version kmix. I have kde5.kmix in my configuration.nix. Kmix was available before the big changes to KDE5 packaging.

```
nix-env -qa kmix
```

Only returns returns kde4 version - kmix-4.14.3

cc @ttuegel

---
GitHub: https://github.com/NixOS/nixpkgs/issues/11598
