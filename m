From: "fadenb" <fadenb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] graylogPlugins: update existing and add new plugins
Date: Sun, 10 Sep 2017 15:59:22 +0000
Message-ID: <29211@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29211
X-GitHub-Login: fadenb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
* Updates for existing plugins
* Some plugins were moved to graylog-labs GitHub organization (updated download URL and homepage)
* Added new plugins

graylog-aggregates: 1.1.1 -> 2.0.0
graylog-dnsresolver: init at 1.1.2
graylog-filter-messagesize: init at 0.0.2
graylog-internal-logs: 1.0.0 -> 2.3.0
graylog-metrics: init at 1.3.0
graylog-pagerduty: init at 1.3.0
graylog-slack: init at 2.4.0
graylog-twiliosms: init at 1.0.0

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] Linux
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/29211
base-commit: 92163ec65c5c366c5cdc3fb72e5e57cb1aa36f12
