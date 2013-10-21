From: "ocharles" <ocharles@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: PostgreSQL service overrides 'authentication' option
Date: Mon, 21 Oct 2013 10:33:03 +0000
Message-ID: <1105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/1105
X-GitHub-Login: ocharles
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The service simply overrides `service.postgresql.authentication`, regardless of whether the user has set this option or not.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/1105
