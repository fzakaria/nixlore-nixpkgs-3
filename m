From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] dbeaver: 5.1.5 -> 5.1.6 (18.03)
Date: Tue, 28 Aug 2018 15:59:18 +0000
Message-ID: <45711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45711
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 452ce3915d0d4c8b803cba54888ac03250ec9ced)

###### Motivation for this change

 * [Updates dbeaver 5.1.6](https://dbeaver.io/2018/08/26/dbeaver-5-1-6/).

This cherry-picks #45710 

> **Note**: this is probably the last 18.03 backport of dbeaver, as 18.09 is right around the corner. This update from the upstream project apparently fixes issues with Linux, which is good for a last release
>
> > After all we have reverted to Eclipse 4.7 platform. There were too many bugs and problems with latest version. Especially with Linux platforms
>

###### Things done

- ✔️ Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - ✔️ NixOS
- ✔️ Tested execution of all binary files (usually in `./result/bin/`)
- ✔️ Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

> *As a side note, #34182 is still open and I will still gladly accept any help in figuring out how to build this using the source release.*

---
GitHub: https://github.com/NixOS/nixpkgs/pull/45711
base-commit: 0e9b83fb89441e84258808597f8d0ebb6852a440
