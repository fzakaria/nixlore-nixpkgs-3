From: "ambrop72" <ambrop72@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] opencsg: Fix build related to missing libX11 linking the example.
Date: Wed, 16 Mar 2016 12:11:30 +0000
Message-ID: <13957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13957
X-GitHub-Login: ambrop72
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

See https://hydra.nixos.org/build/32684629 (when Hydra starts working again).

I have only seen this happening on release-16.03 not on master. So please merge at least to release-16.03 (yes this PR is against master). I don't completely understand the error but it looks like some logic for the linking might have changed, or dependencies of libraries have changed to cause this.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/13957
base-commit: a5247ee70597d6ae3bb1f9a403787f8285482dbb
