From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] dbeaver: 4.3.3 -> 5.0.1 (18.03)
Date: Sun, 01 Apr 2018 00:10:33 +0000
Message-ID: <38272@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38272
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 4ae8a448b89e818bf573e51b3e18e44239f76848)

Reason: Updates software as needed.

* * *

 * [Updates dbeaver 5.0.0](https://dbeaver.jkiss.org/2018/03/19/dbeaver-5-0-1/).
 * [Updates dbeaver 5.0.1](https://dbeaver.jkiss.org/2018/03/19/dbeaver-5-0-1/).

As explained on #36362

> While the major version number is increasing, it doesn't seem to include any breaking change. The version increased since it's the release of the new *Mock data generator extension*.

Furthermore, I missed updating 18.03's version to 5.0.0, I wasn't entirely sure the protocol for cherry-picking updates to software to the stable branch. [I have since informed myself](https://logs.nix.samueldr.com/nixos-dev/2018-03-07#1520461616-1520461747;).


###### Things done

- ✔️ Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - ✔️ NixOS
- ✔️ Tested execution of all binary files (usually in `./result/bin/`)
- ✔️ Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

> *As a side note, #34182 is still open and I will still gladly accept any help in figuring out how to build this using the source release.*

---
GitHub: https://github.com/NixOS/nixpkgs/pull/38272
base-commit: b8edfed0e2b3caf42de9c3fee87369267f0e9b6c
