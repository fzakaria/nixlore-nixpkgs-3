From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] curl: fixes installation of 7.15
Date: Sun, 21 Feb 2016 22:29:24 +0000
Message-ID: <13357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13357
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It was trying to install /etc/ssl/cert/ca-certificates.pem

See https://hydra.nixos.org/build/32167398/nixlog/1

---
GitHub: https://github.com/NixOS/nixpkgs/pull/13357
base-commit: 80131f4731a1f845b6c827fe142a6f5e7af01f6a
