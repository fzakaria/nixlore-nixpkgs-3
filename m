From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] git: fix gitweb.cgi runtime dependency on gzip
Date: Fri, 19 Apr 2013 20:47:07 +0000
Message-ID: <472@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

gitweb.cgi uses gzip for creating "snapshots". Without this patch it
doesn't work.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/472
base-commit: be6457fd2c9409a695f88addb8be39494b0bc7fe
