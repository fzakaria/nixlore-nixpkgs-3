From: "fuzzy-id" <fuzzy-id@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Pidgin: Apply patches to support newer libraries
Date: Fri, 23 Oct 2015 12:25:17 +0000
Message-ID: <10558@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10558
X-GitHub-Login: fuzzy-id
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Pidgin is currently linked against gstreamer-0.10 which is abandoned. There [seems to exist a patch](https://hg.pidgin.im/pidgin/main/rev/2415067473ba) to make pidgin work with gstreamer-1.x. (I currently cannot access that link as pidgin.im seems to be down.) 

The [list of patches](http://pkgs.fedoraproject.org/cgit/pidgin.git/tree/) used by the Fedora project might also be of interest here.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/10558
