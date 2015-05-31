From: "wkennington" <wkennington@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/10] linux/make-bootstrap-tools: Add support for a real XZ and HTTPS in curl
Date: Sun, 31 May 2015 02:30:24 +0000
Message-ID: <8081@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8081
X-GitHub-Login: wkennington
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This change makes bootstrap-tools.tar.xz 500k larger which should be inconsequential given that bootstrap-tools is already 26MB. It also reduces the overall size of the bootstrap-tools tarball by dynamically determining what libraries it needs to include at build time. Note this is the first of 2 PR's

---
GitHub: https://github.com/NixOS/nixpkgs/pull/8081
base-commit: 9395a4c645530d17e21b76f46384954d2417a668
