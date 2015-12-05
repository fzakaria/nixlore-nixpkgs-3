From: "DamienCassou" <DamienCassou@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: systemctl --user stopped working
Date: Sat, 05 Dec 2015 08:28:23 +0000
Message-ID: <11480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11480
X-GitHub-Login: DamienCassou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've just updated to Gnome 3.18 and this is what I get in gnome-terminal:

```
$ systemctl --user
Failed to list units: Process org.freedesktop.systemd1 exited with status 1

$ emacs-service status
Failed to get properties: Process org.freedesktop.systemd1 exited with status 1
```

I've tried to go back to 3.16 but the problem persists. I guess I did something wrong, but I've no idea where.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/11480
