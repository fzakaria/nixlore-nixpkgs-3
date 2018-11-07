From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] dbeaver: 5.2.2 -> 5.2.4 (18.09)
Date: Wed, 07 Nov 2018 03:02:54 +0000
Message-ID: <49851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49851
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit fada4e87b88058682e975863479909c230728799)

###### Motivation for this change

 * [Updates dbeaver 5.2.3](https://dbeaver.io/2018/10/21/dbeaver-5-2-3/).
 * [Updates dbeaver 5.2.4](https://dbeaver.io/2018/11/05/dbeaver-5-2-4/).

This cherry-picks #49850

###### Things done

- ✔️ Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - ✔️ NixOS
- ✔️ Tested execution of all binary files (usually in `./result/bin/`)
- ✔️ Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

> *As a side note, #34182 is still open and I will still gladly accept any help in figuring out how to build this using the source release.*

---
GitHub: https://github.com/NixOS/nixpkgs/pull/49851
base-commit: cf597f0926a5d63f42dd4bbc6bc70b1e53807e73
