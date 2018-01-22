From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] dbeaver: 4.3.2 -> 4.3.3
Date: Mon, 22 Jan 2018 04:50:10 +0000
Message-ID: <34129@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34129
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

New release:

 * https://dbeaver.jkiss.org/2018/01/21/dbeaver-4-3-3/

###### Things done

- ✔️ Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - ✔️ NixOS
   - 🚫 macOS
   - ✖️ other Linux distributions
- ✔️ Tested execution of all binary files (usually in `./result/bin/`)
- ✔️ Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).
- ✔️ Built using `env -i NIX_REMOTE=daemon 'NIX_OTHER_STORES=/run/nix/remote-stores/*/nix' NIX_CONF_DIR=/etc/nix nix-build -A dbeaver`

---
GitHub: https://github.com/NixOS/nixpkgs/pull/34129
base-commit: 931a0b8be80661902baefb3e7d55403be893e0e6
