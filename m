From: "ryantm" <ryantm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] matterbridge: fix src hash
Date: Mon, 18 Sep 2017 21:22:30 +0000
Message-ID: <29543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29543
X-GitHub-Login: ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I used the wrong source hash because of some kind of metadata problem.
See https://github.com/NixOS/nixpkgs/pull/28892#issuecomment-330344570
for details.

cc @joachifm

---
GitHub: https://github.com/NixOS/nixpkgs/pull/29543
base-commit: 7f89abd8201385c9b01db1cd708fb7f1b897b2e7
