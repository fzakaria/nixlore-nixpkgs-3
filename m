From: "codyopel" <codyopel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] chromaprint: 1.1 -> 1.2
Date: Tue, 07 Apr 2015 09:03:30 +0000
Message-ID: <7230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7230
X-GitHub-Login: codyopel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ehmry
I removed the `postInstall` section, the `fpcalc` executable installs correctly to `$out/bin`

---
GitHub: https://github.com/NixOS/nixpkgs/pull/7230
base-commit: e7306302d0cdcf382fb3e55a33944161bfec59e8
