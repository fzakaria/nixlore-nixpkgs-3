From: "smola" <smola@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Conflict between IDEA packages
Date: Sun, 15 Feb 2015 11:00:06 +0000
Message-ID: <6354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6354
X-GitHub-Login: smola
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

IDEA packages (pycharm, idea-ultimate, idea-community, etc) have a conflict on fsnotifier/fsnotifier64.

idea-community and idea-ultimate also conflict because both create "idea" wrapper.

pycharm-professional and pycharm-community have the same conflict.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/6354
