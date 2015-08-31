From: "sg2002" <sg2002@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: VNC service with KDE
Date: Mon, 31 Aug 2015 23:21:35 +0000
Message-ID: <9585@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9585
X-GitHub-Login: sg2002
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since jobs are deprecated, people who want to get a VNC server running need to use systemd.

The problem is that writing a systemd unit for, for example tightvnc with KDE is extremely hard, since you have to pass to it every single path that KDE needs.

So NixOS would probably need to provide some kind of "KDE in VNC" package, that would provide those paths and can be easily required by a systemd unit.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/9585
