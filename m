From: "WilliButz" <WilliButz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] grafana: 5.1.4 -> 5.2.3
Date: Wed, 29 Aug 2018 12:53:25 +0000
Message-ID: <45746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45746
X-GitHub-Login: WilliButz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

includes fix for [CVE-2018-558213](https://community.grafana.com/t/grafana-5-2-3-and-4-6-4-security-update/10050)

(cherry picked from commit c847fbb54eec529556ab0c9816ff6da50e462554)

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [x] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
/cc @fpletz @vcunat

---
GitHub: https://github.com/NixOS/nixpkgs/pull/45746
base-commit: 561866ab17b6b51ec2aa59f8dbd229f9848b1385
