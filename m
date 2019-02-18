From: "memberbetty" <memberbetty@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: glib out of date
Date: Mon, 18 Feb 2019 13:42:02 +0000
Message-ID: <55999@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/55999
X-GitHub-Login: memberbetty
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
We currently have 2.58.2 in master.
We need to have 2.58.3, because of https://gitlab.gnome.org/GNOME/glib/issues/1645. 

I don't know about the impact of having 2.58.3 also in 18.09, but if that's possible that would be better. 

### Steps to reproduce
It breaks various applications currently, including Google Chrome.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/55999
