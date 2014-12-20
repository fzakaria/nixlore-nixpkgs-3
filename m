From: "8573" <8573@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Unison: Use HTTPS, not HTTP
Date: Sat, 20 Dec 2014 20:10:39 +0000
Message-ID: <5417@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5417
X-GitHub-Login: 8573
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This commit changes the URLs in
`pkgs/applications/networking/sync/unison/default.nix` to use HTTPS,
rather than HTTP.

These URLs refer to the following domains:
- `www.seas.upenn.edu`, which uses a HTTPS certificate issued by
  “COMODO Extended Validation Secure Server CA”, and
- `www.cis.upenn.edu`, which uses a HTTPS certificate issued by
  “InCommon RSA Server CA”.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/5417
base-commit: eff240d9d949857b0174d0db88b2f027dba5a552
