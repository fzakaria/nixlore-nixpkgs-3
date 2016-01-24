From: "tomberek" <tomberek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Gateone: fix cacerts dependency
Date: Sun, 24 Jan 2016 22:01:23 +0000
Message-ID: <12601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12601
X-GitHub-Login: tomberek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update to latest version and give gateone access to cacerts (required for some authentication schemes).

postInstall will ensure assets are available where they are expected to be.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/12601
base-commit: e9950f465c22e929b5048f1d3c2a38d2ba9102b5
