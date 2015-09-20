From: "cstrahan" <cstrahan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos-generate-config: detect brcmfmac requirement
Date: Sun, 20 Sep 2015 22:37:30 +0000
Message-ID: <9971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9971
X-GitHub-Login: cstrahan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This makes `nixos-generate-config` list the `brcmfmac` wireless module
in `kernelModules` when necessary.

See #9948

---
GitHub: https://github.com/NixOS/nixpkgs/pull/9971
base-commit: 4cbed031e366f122a5405569b3a747059574c798
