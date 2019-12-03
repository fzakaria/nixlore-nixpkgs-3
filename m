From: "teh" <teh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Gnome 3.34 night mode doesn't work
Date: Tue, 03 Dec 2019 19:27:50 +0000
Message-ID: <74934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/74934
X-GitHub-Login: teh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

* mutter requires this patch: https://gitlab.gnome.org/GNOME/mutter/merge_requests/840.diff
* I built and tested the patch on top of `bb1013511e` (current unstable) and it compiles + fixes the issue.

@jtojnar want me to create a PR?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/74934
