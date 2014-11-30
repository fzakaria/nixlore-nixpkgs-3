From: "lucabrunox" <lucabrunox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] GNOME 3.14
Date: Sun, 30 Nov 2014 14:55:00 +0000
Message-ID: <5192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5192
X-GitHub-Login: lucabrunox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Original PR #5052 

Problems:
- We use NM 0.9.10.0 only in GNOME 3.14 for now, until a bug which shows vbox interface in the UI is fixed.
- Since GNOME 3.12 does not work well with GTK+ 3.14, we use GTK+ 3.14 only for GNOME 3.14. This means a lot of rebuilds because of the two gtk (and two webkit). I will drop GNOME 3.12 as soon as possible.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/5192
base-commit: c2e1fbd9cff797246974f2f87e0473f7a9973430
