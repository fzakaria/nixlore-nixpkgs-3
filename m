From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] python-packages statsmodels: init at 0.6.1
Date: Sat, 04 Jul 2015 14:39:13 +0000
Message-ID: <8637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8637
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Requires #8635

I've disabled the tests, because one test requires an optional dependency. The optional dependency is X-13 ARIMA, which isn't available in nixpkgs.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/8637
base-commit: 5ca01c71d1c18e70cd4034ca74eaa90de6655a22
