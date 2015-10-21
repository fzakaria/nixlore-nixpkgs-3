From: "markus1189" <markus1189@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] Add 5.12.1 version of Apache ActiveMQ in addition to 5.8.0
Date: Wed, 21 Oct 2015 11:33:57 +0000
Message-ID: <10509@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10509
X-GitHub-Login: markus1189
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The Apache ActiveMQ version is currently at `5.8.0`, the most recent stable version is `5.12.1`.

I looked at the `tomcat` `.nix` files and used that as a template to add another entry for activemq 5.12.1, without overwriting the 5.8.0 version.

If there is no reason to keep the old 5.8.0 version around an alternative would be to just bump that one.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/10509
base-commit: 70d7cfdb8c4bb970daff73418389d7dbadf69005
