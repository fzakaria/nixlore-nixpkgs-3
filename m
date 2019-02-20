From: "telotortium" <telotortium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] tt-rss: Fix syntax error in config.php DB_PASS field
Date: Wed, 20 Feb 2019 00:24:50 +0000
Message-ID: <56076@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56076
X-GitHub-Login: telotortium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Empty password case would write `define('DB_PASS', )` instead of `define('DB_PASS', '')`.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/56076
base-commit: 341f42b64773285da19d024340e0104401ea8864
