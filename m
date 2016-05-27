From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] diod service: Capabilities -> CapabilityBoundingSet
Date: Fri, 27 May 2016 14:47:39 +0000
Message-ID: <15756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15756
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`Capabilities` is obsolete in recent systemd and will be simply ignored.

Note: this is the only service using `Capabilites`, per `git grep`.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/15756
base-commit: f0de1c75b5241544eb80e05a0ed60acc6a1e27f8
