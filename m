From: "jfrankenau" <jfrankenau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Update Evince due to CVE-2017-1000083
Date: Fri, 14 Jul 2017 16:33:09 +0000
Message-ID: <27388@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27388
X-GitHub-Login: jfrankenau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There is a [bug](https://bugzilla.gnome.org/show_bug.cgi?id=784630) in Evince which has been assigned CVE-2017-1000083. The fix should be cherry-picked to release. I have no idea how to do this as the update script for Gnome only picks tagged application releases if I understand correctly. The backported fix for Gnome 3.22 can be found here: https://git.gnome.org/browse/evince/commit/?h=gnome-3-22&id=fa072dbbfd964e85b4a54f8e34751cf62c77d0ea

---
GitHub: https://github.com/NixOS/nixpkgs/issues/27388
