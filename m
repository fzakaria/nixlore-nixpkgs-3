From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Revert "Basic Declaritive Network Configuration in wpa_supplicant Service"
Date: Tue, 05 Jan 2016 18:34:59 +0000
Message-ID: <12164@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12164
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Reverts NixOS/nixpkgs#12015 because it breaks evaluation: https://github.com/NixOS/nixpkgs/pull/12015#issuecomment-169021244. @globin, please submit this patch again once the underlying error is fixed, and it would also be great to address Eelco's comment from https://github.com/NixOS/nixpkgs/pull/12015#discussion_r48864628.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/12164
base-commit: 1974ced66625c983b251b3cc6de62b4b46cef551
