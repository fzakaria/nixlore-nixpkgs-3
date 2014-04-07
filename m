From: "lucabrunox" <lucabrunox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] gst-plugins-bad: disable faac by default because it's unfree
Date: Mon, 07 Apr 2014 13:38:25 +0000
Message-ID: <2159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2159
X-GitHub-Login: lucabrunox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A lot of packages are not built in hydra due to gst-plugins-bad
being unfree. Make faac dependency optional.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/2159
base-commit: e49e74ebf48ba1edd6ee2bcfa5d14158beb7aaf8
