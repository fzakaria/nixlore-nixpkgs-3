From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] grsecurity: enable GRKERNSEC_NO_SIMULT_CONNECT by default
Date: Tue, 11 Nov 2014 12:27:38 +0000
Message-ID: <4937@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4937
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This option disables a "feature" that allows to TCP clients to connect with each other. I am unaware of any legitimate use-case for this ability.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/4937
base-commit: 9395a4c645530d17e21b76f46384954d2417a668
