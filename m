From: "lucabrunox" <lucabrunox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/21] gedit, libmediaart, fix xdg-user-dirs, enable GI in grilo, prioritize nautilus mimetype, seahorse, gnome-music, glade, gnome-documents
Date: Fri, 18 Apr 2014 23:26:51 +0000
Message-ID: <2315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2315
X-GitHub-Login: lucabrunox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The baobab mimetype removal is a temporarily hack. A better solution would be to create a gnome-mimeapps.list as described here: http://standards.freedesktop.org/mime-apps-spec/mime-apps-spec-latest.html . I'm going to work on it in this PR.
Also move some packages to the right gnome3 subdir.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/2315
base-commit: 83d0fd30786e42058bb205eee5901ea31571bbcd
