From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: avahi-daemon does not start at boot
Date: Mon, 12 Jan 2015 02:07:47 +0000
Message-ID: <5721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/5721
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since NixOS 14.12, setting `services.avahi.enable = true` does not start `avahi-daemon` at boot. I must manually run `systemctl start avahi-daemon` after every boot. One other user complained to me about this on IRC, but I cannot recall who.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/5721
