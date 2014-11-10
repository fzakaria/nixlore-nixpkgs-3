From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: systemd-logind problem?
Date: Mon, 10 Nov 2014 17:20:51 +0000
Message-ID: <4923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/4923
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm getting the following on staging (`/var/log/Xorg.0.log`):

```
(EE) systemd-logind: failed to get session: PID 13553 does not belong to any known session
```

**TL;DR of the discussion: it seems not to cause any problems.**

Any ideas if it's even a problem? @edolstra?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/4923
