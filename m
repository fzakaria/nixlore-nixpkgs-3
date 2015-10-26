From: "Pitometsu" <Pitometsu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Nix-shell start bash
Date: Mon, 26 Oct 2015 05:57:49 +0000
Message-ID: <10619@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10619
X-GitHub-Login: Pitometsu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

``` nix
users.defaultUserShell = "/run/current-system/sw/bin/zsh";
programs.zsh.enable = true;
```

But `nix-shell` start `bash`. Why?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/10619
