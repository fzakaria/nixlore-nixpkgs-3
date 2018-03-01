From: "shlevy" <shlevy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/36] Cross-compiled NixOS
Date: Thu, 01 Mar 2018 20:02:14 +0000
Message-ID: <36187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36187
X-GitHub-Login: shlevy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This includes a slew of fixes to get NixOS cross-compiling. Highlights:

1. Cross-building systemd
2. Cross-building perl modules (https://github.com/NixOS/nixpkgs/commit/306d5cdf03ad6375861a20b8885ef38699ca3c23)
3. Cross-compile safe `ldd` (https://github.com/NixOS/nixpkgs/commit/897b7c7e9b45c6cb272f3221a28f2e5529a52e19)
4. `pkgs.runtimeShell` (https://github.com/NixOS/nixpkgs/commit/e70f61f5a19b00337082ab28a5013e0b440bda92) and fixing NixOS scripts to use it (https://github.com/NixOS/nixpkgs/commit/fec543436d4d35dacde01a9e8b69a2781841f901)
5. The top-level switch to turn it on (https://github.com/NixOS/nixpkgs/pull/36187/commits/34487947ce665d14c340719d844de0be08d7c85f)

![2018-03-01-134030_838x64_scrot](https://user-images.githubusercontent.com/487050/36866862-823552ec-1d61-11e8-8027-edb88bf387cb.png)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/36187
base-commit: 810dd0f9844e56efec66bfbf82c5e0412acbcba7
