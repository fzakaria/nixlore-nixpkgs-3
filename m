From: "pikajude" <pikajude@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] Give fail2ban systemd support
Date: Sat, 02 Aug 2014 01:38:53 +0000
Message-ID: <3429@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3429
X-GitHub-Login: pikajude
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I assume nobody's really been using fail2ban since it has been 0.8 up to now and 0.9 added support for reading the system journal. These commits update it to 0.9.

Also, python27Full is in the pythonPath for fail2ban because otherwise it can't find the _sqlite3 module. If anyone knows a better way to address that problem, I'd like to hear it.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/3429
base-commit: 285741865951ae08c057272ccf22dbe0c3ad0516
