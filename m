From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] androidEnv.platformTools: add /bin
Date: Wed, 22 Apr 2015 14:55:14 +0000
Message-ID: <7515@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7515
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This allows one who just needs `adb` and `fastboot` (frequent need for those who flash their phones) to skip pulling the whole SDK. cc @svanderburg @MP2E (git blame)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/7515
base-commit: 066d6146fc4d84848095b2633d4a82330c271121
