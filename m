From: "obadz" <obadz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] [19.09] opensmtpd: mark as insecure due to CVE-2020-8794 / #80978
Date: Tue, 17 Mar 2020 01:11:17 +0000
Message-ID: <82765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82765
X-GitHub-Login: obadz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Security critical fix #80978 was never backported to 19.09. This marks the package as vulnerable.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/82765
base-commit: 8d7fd7e3f40baf625d1d82bbb1d9818f576f3ce7
