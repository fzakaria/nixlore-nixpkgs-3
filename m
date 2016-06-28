From: "Baughn" <Baughn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] prometheus: Bump all to newest
Date: Tue, 28 Jun 2016 13:34:30 +0000
Message-ID: <16575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16575
X-GitHub-Login: Baughn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Things done
- [ ] Tested using sandboxing
  ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS,
    or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
  - [x] NixOS
  - [ ] OS X
  - [ ] Linux
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

Do you want me to split these into individual commits? FWIW, the various Prometheus repositories are co-developed and interdependent, so bumping just one would make little sense.

Note that the statsd_bridge repository has changed name.

I have tested execution of Prometheus, node_exporter and alertmanager. I don't have a functional setup for the others.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/16575
base-commit: e4f49533d2e0752b545895fbb57d3132cd2e4667
