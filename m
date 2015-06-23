From: "retrry" <retrry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] spotify: remove 32-bit support and old workarounds
Date: Tue, 23 Jun 2015 09:21:11 +0000
Message-ID: <8470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8470
X-GitHub-Login: retrry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Spotify doesn't provide 32-bit support anymore (maybe they will provide it with 1.0) so remove that and clean older workarounds. Tested package on my x86-64 machine.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/8470
base-commit: 3baa1b97c0933a9fcde9e6c6f6f57bc68670fc62
