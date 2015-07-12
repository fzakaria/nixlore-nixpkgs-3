From: "matthiasbeyer" <matthiasbeyer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] vifm: 0.7.8 -> 0.8
Date: Sun, 12 Jul 2015 16:28:46 +0000
Message-ID: <8780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8780
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I did test build this, but only with `nix-build -A`. Actually, the `vifm` executeable tries to call another executeable from the package which converts the RC file or something, but as I do not use vifm, I haven't one.

Someone with vifm in use can test this, please?

---
GitHub: https://github.com/NixOS/nixpkgs/pull/8780
base-commit: c87ee37b551fb3dba7f2980f0dbc7269a6984029
