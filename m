From: "chris-martin" <chris-martin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: systemctl --user not working
Date: Tue, 16 Feb 2016 06:08:17 +0000
Message-ID: <13022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/13022
X-GitHub-Login: chris-martin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is the same issue as #11480, but for KDE 4.

```
$ systemctl --user
Failed to list units: Process org.freedesktop.systemd1 exited with status 1
```

Tested in 15.09 and unstable.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/13022
