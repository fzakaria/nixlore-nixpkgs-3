From: "viric" <viric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Wrong user groups when using lightdm
Date: Wed, 22 Aug 2018 21:32:09 +0000
Message-ID: <45485@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/45485
X-GitHub-Login: viric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Using "lightdm" as displayManager in nixos 18.03 makes the session lack the proper groups.

```
$ id
uid=1000(viric) gid=444(viric) grups=444(viric)
```

Using the slim displayManager the extra groups appear just fine, as in console logins as well.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/45485
