From: "aborsu" <aborsu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] Jenkins enhancement
Date: Wed, 23 Dec 2015 08:35:50 +0000
Message-ID: <11897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11897
X-GitHub-Login: aborsu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Added jenkins http bind port option and prefix option. Creating options instead of relying on extra arguments allows to use these options in jenkins-job-builder (Using a prefix meant it stopped working.)
Also we could use this to create a reverse proxy service for apache, nginx, and (name any proxy capable server you want).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/11897
base-commit: bf9c16d4ace2ea853586c627660953d6a6ccb3dc
