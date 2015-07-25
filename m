From: "edwtjo" <edwtjo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] iproute: don't fixate CONFDIR
Date: Sat, 25 Jul 2015 22:21:31 +0000
Message-ID: <8991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8991
X-GitHub-Login: edwtjo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is needed in order add rules and route multiple uplinks. Without this we are, for instance, unable to create additional tables.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/8991
base-commit: 80533a50431e555369fa9574ce222b2a912bda5f
