From: "Mathnerd314" <Mathnerd314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Use systemd-sysusers
Date: Sat, 05 Jul 2014 21:23:29 +0000
Message-ID: <3191@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/3191
X-GitHub-Login: Mathnerd314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Systemd 215 is released, and has a new way of configuring system user accounts which is much nicer than our current shell-script approach. Systemd should be updated to 215 and then the user/groups creation code changed to write to a systemd-sysusers configuration file.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/3191
