From: "bcdarwin" <bcdarwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] twelf: fix by actually including the Twelf SML heap image in the package...
Date: Tue, 31 Mar 2015 05:14:13 +0000
Message-ID: <7100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7100
X-GitHub-Login: bcdarwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

... and referencing the SML interpreter so the smlnj package won't be gc'd

---
GitHub: https://github.com/NixOS/nixpkgs/pull/7100
base-commit: 9fc4c556202222cd3e533b95ab75e46fab9bba68
