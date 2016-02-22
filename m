From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] CUPS update (second attempt)
Date: Mon, 22 Feb 2016 09:46:32 +0000
Message-ID: <13365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13365
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This also fixes NixOS printing test (see the commit message). It works for me now, also I've updated to the next minor CUPS version (old update was to 2.1.2). I checked the changelog -- there are only bugfixes there compared to 2.1.2, which I've tested more extensively.

cc @domenkozar @lethalman

---
GitHub: https://github.com/NixOS/nixpkgs/pull/13365
base-commit: 9b99fd78fb4a52c7141def7eeb51ae01427b997f
