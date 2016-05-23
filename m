From: "moretea" <moretea@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] apache-kafka: 0.8.2.1 -> 0.9.0.1
Date: Mon, 23 May 2016 13:47:39 +0000
Message-ID: <15642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15642
X-GitHub-Login: moretea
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
- [X] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`

```
$ nix-shell -p nox --run "nox-review wip --against upstream/master"
==> We're in a git repo, trying to fetch it
Building in /run/user/1000/nox-review-j6peuln_: apacheKafka
/nix/store/xbijb378y89kd3jc2xjygfw8d60rc479-apache-kafka-2.11-0.9.0.1
Result in /run/user/1000/nox-review-j6peuln_
total 0
lrwxrwxrwx 1 maarten maarten 69 May 23 15:46 result -> /nix/store/xbijb378y89kd3jc2xjygfw8d60rc479-apache-kafka-2.11-0.9.0.1
```
- [X] Tested execution of all binary files (usually in `./result/bin/`)
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/15642
base-commit: 5eb0e1360abc51e04de131fb3ece22390f251e0c
