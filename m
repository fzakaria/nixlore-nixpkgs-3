From: "joseph-long" <joseph-long@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Typo in oauth2_proxy expression
Date: Sun, 21 Jan 2018 04:16:10 +0000
Message-ID: <34095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/34095
X-GitHub-Login: joseph-long
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It appears that `--github-org` is there twice, rather than `--github-org` and `--github-team` as appropriate. See

https://github.com/NixOS/nixpkgs/blob/83fdd2699c5352416b4b97cb306d5039f2ad5ec2/nixos/modules/services/security/oauth2_proxy.nix#L25

---
GitHub: https://github.com/NixOS/nixpkgs/issues/34095
