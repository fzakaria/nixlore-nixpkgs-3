From: "nomeata" <nomeata@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] ghc-8.4.4.nix: Do not use git.haskell.org
Date: Mon, 30 Mar 2020 07:14:02 +0000
Message-ID: <83756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83756
X-GitHub-Login: nomeata
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

which was deprecated in 2018 and is now gone for good. I guess many
won’t notice because the nix-cache kept the files around?

(cherry picked from commits
b872b8a2009d68636fce8e4078dc9e65a70547fe and 29ca177c684cb42f0ea57171be5653b9b5060ba7)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/83756
base-commit: c7363c2b97e0e4eb127e6a32b3207cc00eac3409
