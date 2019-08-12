From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] libetpan: 1.8 -> 1.9.3
Date: Mon, 12 Aug 2019 02:32:14 +0000
Message-ID: <66505@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66505
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
fixing @r-ryantm packages that fail to auto-update

###### Things done

- [X] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [X] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [X] Tested compilation of all pkgs that depend on this change using `nix-shell -p nix-review --run "nix-review wip"`
- [X] Tested execution of all binary files (usually in `./result/bin/`)
- [X] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

###### Notify maintainers

cc @

```
[3 built, 9 copied (71.8 MiB), 22.9 MiB DL]
3 package were build:
clawsMail libetpan mailcore2
```
```
$ nix path-info -Sh ./results/libetpan
/nix/store/4s3mnh9mz3hjrlrs3kph5zxih685ybdr-libetpan-1.9.3        40.4M
```
```
$ nix path-info -Sh ./result
/nix/store/yfnm97lnpk244x0g3jkfly5c50f8k36n-libetpan-1.8          40.4M
```

---
GitHub: https://github.com/NixOS/nixpkgs/pull/66505
base-commit: ee877d7b194f564e6a27d327b866288f6e50b37c
