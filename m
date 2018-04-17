From: "wmertens" <wmertens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Support user-data in minimal ISO image (Was: Add cloud-init service to minimal ISO)
Date: Tue, 17 Apr 2018 15:43:53 +0000
Message-ID: <39076@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/39076
X-GitHub-Login: wmertens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There are other cloud providers than AWS that support the userdata system.

Since the minimal ISO works everywhere, I propose that the ISO gets `services.cloud-init.enabled = true;`. If there is no config source, nothing will happen, and thus the minimal ISO can be used to bootstrap on cloud services.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/39076
