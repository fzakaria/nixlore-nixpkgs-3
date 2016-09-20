From: "shlevy" <shlevy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: "Inappropriate ioctl for device while reading flags on /var/empty" when /var/empty is on tmpfs
Date: Tue, 20 Sep 2016 09:53:37 +0000
Message-ID: <18781@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18781
X-GitHub-Login: shlevy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`chattr` during system activation fails if /var/empty is on a tmpfs (e.g. in my case because / is a tmpfs).

---
GitHub: https://github.com/NixOS/nixpkgs/issues/18781
