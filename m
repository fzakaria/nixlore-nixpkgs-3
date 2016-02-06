From: "jerith666" <jerith666@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] eclipse: run with the jdk, not the jre
Date: Sat, 06 Feb 2016 16:01:01 +0000
Message-ID: <12848@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12848
X-GitHub-Login: jerith666
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is necessary so that tools like native2ascii are available to
maven eclipse integration (m2e).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/12848
base-commit: 8ade67e8c18fccc65be9014792517e5d04f3b484
