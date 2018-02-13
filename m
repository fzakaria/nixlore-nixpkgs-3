From: "lassulus" <lassulus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] gnunet service: set private TMPDIR
Date: Tue, 13 Feb 2018 22:26:16 +0000
Message-ID: <34945@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34945
X-GitHub-Login: lassulus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

gnunset service has a lot of errors if you just `services.gnunet.enable = true;`.
none of the gnunet programs seems to work.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/34945
base-commit: eef9d363e1c16455b034f7d4324edd6b5bee7950
