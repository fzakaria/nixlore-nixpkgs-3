From: "cstrahan" <cstrahan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] fix mkpasswd: use the git repository
Date: Sat, 17 May 2014 02:12:59 +0000
Message-ID: <2673@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2673
X-GitHub-Login: cstrahan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This fixes the mkpasswd package. Debian removed v5.1.1 from their FTP server, so this uses the official git repo instead.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/2673
base-commit: 3ce6ce149e8f9c27367c94c3c024ab04be89e7eb
