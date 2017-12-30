From: "lukateras" <lukateras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] libinput: disableWhileTyping = false by default
Date: Sat, 30 Dec 2017 22:06:36 +0000
Message-ID: <33215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33215
X-GitHub-Login: lukateras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Enabling it is not a libinput default, and makes it impossible to play games, or even use shortcuts comfortably. More importantly, libinput palm rejection is good enough to prevent accidental cursor movement on typing.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/33215
base-commit: 810ec3f8bd573f437c850935de707c4025cb57db
