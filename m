From: "mpickering" <mpickering@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Example Python overlay doesn't evaluate
Date: Sat, 30 Jun 2018 15:37:44 +0000
Message-ID: <42823@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/42823
X-GitHub-Login: mpickering
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The overlay in the [Python documentation](https://nixos.org/nixpkgs/manual/#how-to-override-a-python-package-using-overlays) is broken. There is no attribute `bepasty-server` in the python package set. 

The example should be updated to something which works.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/42823
