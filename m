From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] firewall service: fix pingLimit example value
Date: Tue, 20 Jan 2015 07:48:10 +0000
Message-ID: <5862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5862
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The example uses single dashes, whereas iptables requires double dashes.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/5862
base-commit: 02e7a4d403798f3bdfe92283066f227732f886c8
