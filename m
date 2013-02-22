From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] bacula: fix version mismatch between name and src attribute
Date: Fri, 22 Feb 2013 20:11:17 +0000
Message-ID: <332@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Commit 207443b1849e7b1ce65059d2fdad81db04cc75d8 ("upgrade bacula")
updated the backula version in the src attribute but forgot to update
the version number in the name attribute.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/332
base-commit: 07bd695e455248d37405498b5d8c6baf3e2757ec
