From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] grsecurity: add GRKERNSEC_DENYUSB option (disabled by default)
Date: Tue, 11 Nov 2014 12:32:41 +0000
Message-ID: <4938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4938
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This option tells the kernel to ignore plug-in events of USB devices. Useful to protect against attacks with malicious hardware. Currently disabled by default, though.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/4938
base-commit: f9fddf1e78e48f1810a1ac60431adc17ffc62700
