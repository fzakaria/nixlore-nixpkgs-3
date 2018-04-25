From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] lsof: 4.90 -> 4.91
Date: Wed, 25 Apr 2018 17:51:29 +0000
Message-ID: <39497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39497
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Issue mentioned bump may help, untested.

https://github.com/NixOS/nixpkgs/issues/39496

FWIW, snippet from `00DIST` (4.90 -> 4.91):

                A bug has been reported in the PTY endpoint processing of
                Linux lsof 4.90 by Peter Wu <peter@lekensteyn.nl>, making it
                necessary for me to release another revision of lsof.

                This revision applies two fixes that correct the Linux PTY
                endpoint processing bug. Masatake YAMATO <yamato@redhat.com>
                supplied the fixes.

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/39497
base-commit: 43c837b578b5ce08dd08c41bfece83fd5e652755
