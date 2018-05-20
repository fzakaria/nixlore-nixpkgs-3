From: "chdsbd" <chdsbd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: bash syntax error with python36
Date: Sun, 20 May 2018 05:40:29 +0000
Message-ID: <40804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/40804
X-GitHub-Login: chdsbd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
Running `nix-shell -p python36` produces the following error message:
`bash: /nix/store/w3k60lgxbkj1sj1zpyh50671qpky0v1w-stdenv-darwin/setup: line 135: syntax error near unexpected token `('`

However, if I run `nix-shell -p python36 --pure --run python3`, the python shell is brought up without issue.

### Steps to reproduce
- Run `nix-shell -p python36`

 I don't have an identical machine to reproduce the issue. I couldn't reproduce this on `Darwin 16.7.0, macOS 10.12.6`

## Technical details
 - system: `"x86_64-darwin"`
 - host os: `Darwin 17.5.0, macOS 10.13.4`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.0.2`
 - channels(root): `"nixpkgs-18.09pre133932.ee28e35ba37"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/40804
