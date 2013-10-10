From: "offlinehacker" <offlinehacker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nginx: Add optional patch for syslog support
Date: Thu, 10 Oct 2013 00:42:23 +0000
Message-ID: <1055@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1055
X-GitHub-Login: offlinehacker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This enables systemd journal to capture nginx access and error log messages, and you don't have to write to separate files.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/1055
base-commit: 282b5ac5f0c3928defcad02e04c4a6c592dd6a80
