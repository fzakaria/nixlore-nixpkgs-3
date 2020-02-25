From: "vanschelven" <vanschelven@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] python.pkgs.httpretty: disable flaky test
Date: Tue, 25 Feb 2020 13:36:43 +0000
Message-ID: <81020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81020
X-GitHub-Login: vanschelven
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

The test fails intermittently as noted upstream: https://github.com/gabrielfalcao/HTTPretty/issues/376

(cherry picked from commit c597007cce813c7fa5afb8ed9866d6aa0694bae5)

See the PR to master: https://github.com/NixOS/nixpkgs/pull/80699

ZHF: #80379

---
GitHub: https://github.com/NixOS/nixpkgs/pull/81020
base-commit: 9fbbbf7ccc681589947a1cbb2dc5cc555a895410
