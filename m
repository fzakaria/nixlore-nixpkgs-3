From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/postgresql: improve EOL warning/error messages
Date: Wed, 30 Dec 2026 15:24:21 +0000
Message-ID: <609473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609473
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261230152421.8tj1j0jT6umJ_5gmdWmypDMxLmEmyDpWsUDLAT2TnHw@z>

The previous error message did not give any context or instructions. The warning message was more informative, but it wasn't used, so users were never warned.

I made both messages explicit and made postgresql 15 (the oldest supported version) raise a warning.

Tested `nixosTests.postgresql`.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/609473
base-commit: b81e9f8b143b78e7e088b77540d808d900dcaf88
