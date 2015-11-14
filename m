From: "layus" <layus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] lighttpd: fix mod_rewrite appearing twice
Date: Sat, 14 Nov 2015 15:07:12 +0000
Message-ID: <11020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11020
X-GitHub-Login: layus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

mod_rewrite was introduced twice by the logic supposed to avoid duplicates...

---
GitHub: https://github.com/NixOS/nixpkgs/pull/11020
base-commit: 60ba5ad4797144462249a24b5aaece9032251b44
