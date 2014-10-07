From: "DamienCassou" <DamienCassou@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Using the 'memory' GSettings backend
Date: Tue, 07 Oct 2014 16:01:21 +0000
Message-ID: <4415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/4415
X-GitHub-Login: DamienCassou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This output in journalctl is looking very suspicious (according to someone on #gnome):

``` journalctl
Oct 07 12:23:40 luz3 gnome-session[1765]: GLib-GIO-Message: Using the 'memory' GSettings backend.  Your settings will not be saved or shared with other applications.
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/4415
