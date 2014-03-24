From: "thoughtpolice" <thoughtpolice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] ssdeep: remove Darwin from Hydra platforms for now
Date: Mon, 24 Mar 2014 22:51:04 +0000
Message-ID: <2027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2027
X-GitHub-Login: thoughtpolice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I really need to get Nix on my Darwin machine, but at the moment this just fixes `ssdeep` to only work on Linux (as there's a bug requiring `patchelf` to fix that I haven't made a patch for yet).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/2027
base-commit: c814dab2eeb97c15f4a309e69435988fc3e65c6a
