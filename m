From: "maximedenes" <maximedenes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] coqPackages.dpdgraph: remove support for coq 8.7
Date: Sun, 22 Oct 2017 20:57:03 +0000
Message-ID: <30698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30698
X-GitHub-Login: maximedenes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

coqPackages_8_7.dpdgraph won't build since Coq 8.7.0 is not yet supported
upstream.

###### Motivation for this change

coq-dpdgraph was not released for Coq 8.7.0, so I don't understand why this was pushed. @jwiegley can you confirm that this never built? Or did I miss something in my setup?

By the way, a new release of coq-dpdgraph should happen soon.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/30698
base-commit: 63f7456f6ac63ec03268eb85766153cdb9b6d444
