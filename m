From: "luispedro" <luispedro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] sortmerna: init at 3.0.3
Date: Fri, 12 Jul 2019 13:37:47 +0000
Message-ID: <64669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64669
X-GitHub-Login: luispedro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a useful package in bioinformatics, the corresponding bioconda package has [> 50,000 downloads](https://anaconda.org/bioconda/sortmerna)


###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [ ] NixOS
   - [ ] macOS
   - [x] other Linux distributions
- [x] Tested execution of all binary files (usually in `./result/bin/`)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/64669
base-commit: 8a866548cce841c742c9a01ff998740759940312
