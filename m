From: "stephenmw" <stephenmw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Sane default configuration for sabnzbd module
Date: Mon, 04 May 2015 00:04:45 +0000
Message-ID: <7680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7680
X-GitHub-Login: stephenmw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Added option to set user. Use unprivileged user by default. Add sane default
for configuration location.

This is my first PR to nixpkgs. Go easy on me :-)

Also, this will probably break people currently using sabnzbd since it sets different permissions.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/7680
base-commit: 7556fe4cf6fa4df77e96a238b6c12b10fbe991d8
