From: "rizary" <rizary@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: rev different betwen nix-prefetch-git and prefetch-github
Date: Sat, 18 May 2019 15:56:49 +0000
Message-ID: <61678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/61678
X-GitHub-Login: rizary
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi, if I am running `nix-prefetch-github --nix` without specify `--rev` option, why the result is different from `nix-prefetch-git` command?

`nix-prefetch-github` seems prefetch old `rev` instead of newest like `nix-prefetch-git` did. Can you explain about this?Is this intended result from `nix-prefetch-github`?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/61678
