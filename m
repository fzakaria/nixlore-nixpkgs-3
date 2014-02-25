From: "coreyoconnor" <coreyoconnor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] correct tapButtons in synaptics config.
Date: Tue, 25 Feb 2014 00:05:38 +0000
Message-ID: <1833@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1833
X-GitHub-Login: coreyoconnor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The previous implementation relied on the last X11 input settings to take effect if there were multiple declarations. This did not work as expected for me. This change removes any ambiguity.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/1833
base-commit: ec09c7d34e6edf9c503cde439252f0dd5d721a7e
