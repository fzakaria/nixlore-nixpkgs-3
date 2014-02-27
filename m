From: "lucabrunox" <lucabrunox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] gnome3: Setup hook for gdk-pixbuf and gnome-icon-theme
Date: Thu, 27 Feb 2014 20:33:04 +0000
Message-ID: <1850@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1850
X-GitHub-Login: lucabrunox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add necessary paths to the environment so that
applications can find icons.

Showcase with yelp and baobab. Other applications have to be updated as well if this change is ok.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/1850
base-commit: ebe57b1ac83792128c8ef613f9009e2234bb05b3
