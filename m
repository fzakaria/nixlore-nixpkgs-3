From: "devhell" <devhell@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] attic: Refactor and fix SHA
Date: Sun, 15 Mar 2015 18:21:34 +0000
Message-ID: <6820@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6820
X-GitHub-Login: devhell
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Let's move from fetchzip to fetchFromGitHub. This was done as a result
of receiving the wrong SHA.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/6820
base-commit: 849df05f6c6651140a18f7893b225ad37a84a447
