From: "FPtje" <FPtje@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] fetchadc: removed
Date: Mon, 30 Oct 2017 15:50:55 +0000
Message-ID: <30973@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30973
X-GitHub-Login: FPtje
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

At Nixcon hackathon during a documentation initiative we found that the function isn't being used anywhere. This PR removes the function from `all-packages.nix` and `pkgs/build-support/fetchadc`.

@copumpkin

---
GitHub: https://github.com/NixOS/nixpkgs/pull/30973
base-commit: 4a4f6ba41878d514d7c2616c85242ff31a13a06b
