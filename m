From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] zathura: pass gsettings schemas
Date: Wed, 05 Jun 2019 12:05:05 +0000
Message-ID: <62726@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62726
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

File chooser dialogue in print dialogue requires GTK’s GSettings schemas or it will trigger a trap.

Closes: https://github.com/NixOS/nixpkgs/issues/16287

---
GitHub: https://github.com/NixOS/nixpkgs/pull/62726
base-commit: 3b30e615391b470033358b2ee6f3bd69d46ca1c2
