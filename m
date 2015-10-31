From: "jgertm" <jgertm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Fixed wrong documentation for Wake-On-LAN feature
Date: Sat, 31 Oct 2015 12:01:40 +0000
Message-ID: <10746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10746
X-GitHub-Login: jgertm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The documentation for the wake-on-lan feature described the method "magickey", whilst the code expected "magicpacket".
This commit aligns the documentation and code.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/10746
base-commit: 7eea66cabeaaefa0961cf38630a17aee0e2dd536
