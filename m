From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] fish: pick up completion files from other packages
Date: Fri, 08 Apr 2016 02:23:49 +0000
Message-ID: <14526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14526
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Some packages bring their own completions in
/share/fish/vendor_completions.d. Now they are picked up by fish from
every path in NIX_PROFILES.

cc @aszlig

---
GitHub: https://github.com/NixOS/nixpkgs/pull/14526
base-commit: bd4720a7d6248ca01996fe801e5edfe5ce1804b7
