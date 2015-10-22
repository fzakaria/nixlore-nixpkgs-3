From: "bobvanderlinden" <bobvanderlinden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Slic3r: 1.2.7 -> 1.2.9
Date: Thu, 22 Oct 2015 12:26:44 +0000
Message-ID: <10533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10533
X-GitHub-Login: bobvanderlinden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upgrades Slic3r to latest version. Encode-Locale 1.05 was required, so this package was also upgraded. I have not tested whether other packages break due to Encode-Locale 1.03 -> 1.05. Let me know if there are practical ways to do so.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/10533
base-commit: 2b71fdbbc36e560b73da5a6a6c10505f82decc80
