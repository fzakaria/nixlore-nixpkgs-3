From: "pjones" <pjones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Add dependency for wicd-gtk to use the systray
Date: Tue, 10 Mar 2015 21:23:05 +0000
Message-ID: <6748@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6748
X-GitHub-Login: pjones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

wicd-gtk supports systray notifications as long as the python notification library is installed.  This change adds that library as a dependency.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/6748
base-commit: 7b6e2e1c689a40b9a077a819322d5b571ea76642
