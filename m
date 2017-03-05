From: "layus" <layus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] chromium: fix .desktop file name
Date: Sun, 05 Mar 2017 14:08:15 +0000
Message-ID: <23518@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23518
X-GitHub-Login: layus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The desktop file must be name "chromium-browser.desktop" because it is
used as-is when setting chromium as the default browser.

See https://cs.chromium.org/chromium/src/chrome/browser/shell_integration_linux.cc?l=657&rcl=34b92857a547538555be6a38e95f7e95ab9b6842

Fixes #4370 for chromium.

/cc @domenkozar for https://github.com/NixOS/nixpkgs/issues/4370#issuecomment-64034559

---
GitHub: https://github.com/NixOS/nixpkgs/pull/23518
base-commit: ec202fe9f197226f9c5a62c2e1c07b8a1f72af4c
