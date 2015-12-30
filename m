From: "anderspapitto" <anderspapitto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] steam: use libstdc++ from host, not steam runtime
Date: Wed, 30 Dec 2015 06:27:31 +0000
Message-ID: <12029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12029
X-GitHub-Login: anderspapitto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this fixes https://github.com/NixOS/nixpkgs/issues/10950 for me. I have an intel card, not radeon, but saw the same errors.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/12029
base-commit: cd7612b8419d6f02884927d56718fd41749fe0a1
