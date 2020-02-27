From: "KristianBalaj" <KristianBalaj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: haskellPackages.Spock marked as broken
Date: Thu, 27 Feb 2020 20:54:21 +0000
Message-ID: <81205@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/81205
X-GitHub-Login: KristianBalaj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
Package Spock is marked as broken.
What are the actual steps to solve this issue when I want to use the package in my project?
And what is the reason of this?
(I'm new to nix and haskell so I'm looking for answers.)

**To Reproduce**
Running this command:
`nix-shell -p "haskellPackages.ghcWithPackages (pkgs: [pkgs.Spock])"`

results in this output: 
`error: Package ‘Spock-0.13.0.0’ in /nix/store/hl5404ba6gp3hn8z9a56g06zprzmdzdx-nixpkgs-20.09pre214374.1fe82110feb/nixpkgs/pkgs/development/haskell-modules/hackage-packages.nix:18438 is marked as broken, refusing to evaluate.`

**Metadata**
 - system: `"x86_64-linux"`
 - host os: `Linux 4.4.0-18362-Microsoft, Ubuntu, 18.04.2 LTS (Bionic Beaver)`
 - multi-user?: `no`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.3.3`
 - channels(kristian): `"nixpkgs-20.09pre214374.1fe82110feb"`
 - nixpkgs: `/home/kristian/.nix-defexpr/channels/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/81205
