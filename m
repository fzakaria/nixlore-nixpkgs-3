From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] abcde: fix flac bin output
Date: Mon, 06 Jun 2016 10:30:06 +0000
Message-ID: <16020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16020
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `flac` dependency in `abcde` used the wrong output and the binary didn’t exist.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/16020
base-commit: 76185aedabab132a7b4f0f711bd68af18f5de626
