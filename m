From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] dbeaver: 4.3.3 -> 5.0.2 (18.03)
Date: Mon, 02 Apr 2018 23:16:58 +0000
Message-ID: <38357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38357
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit a829977561159cabcdc915052cdb416799e702af)

Reason: backports the current revision of the software.

* * *

 * [Updates dbeaver 5.0.0](https://dbeaver.jkiss.org/2018/03/19/dbeaver-5-0-1/).
 * [Updates dbeaver 5.0.1](https://dbeaver.jkiss.org/2018/03/19/dbeaver-5-0-1/).
 * [Updates dbeaver 5.0.2](https://dbeaver.jkiss.org/2018/04/02/dbeaver-5-0-2/).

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
GitHub: https://github.com/NixOS/nixpkgs/pull/38357
base-commit: 43f1db5b0dfdd4001dfdcbecb6d83dbc1344e6c1
