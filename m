From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] hugo: 0.58.0 -> 0.58.3
Date: Sun, 29 Sep 2019 11:35:31 +0000
Message-ID: <70012@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70012
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

[Hugo 0.58.1: A couple of Bug Fixes](https://gohugo.io/news/0.58.1-relnotes/)
[Hugo 0.58.2: A couple of Bug Fixes](https://gohugo.io/news/0.58.2-relnotes/)
[Hugo 0.58.3: A couple of Bug Fixes](https://gohugo.io/news/0.58.3-relnotes/)

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [ ] NixOS
   - [ ] macOS
   - [x] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nix-review --run "nix-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Determined the impact on package closure size (by running `nix path-info -S` before and after)
```sh
$ nix path-info -Sh /nix/store/z6ydympl9ljaizcml66vk2vyrn10pn53-hugo-0.58.0
/nix/store/z6ydympl9ljaizcml66vk2vyrn10pn53-hugo-0.58.0	  77.1M
$ nix path-info -Sh /nix/store/3vl1jflw8xm9js4cfl3vz8chfv6p837g-hugo-0.58.3
/nix/store/3vl1jflw8xm9js4cfl3vz8chfv6p837g-hugo-0.58.3	  77.1M
```
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

###### Notify maintainers

cc @schneefux

---
GitHub: https://github.com/NixOS/nixpkgs/pull/70012
base-commit: 2a9d82fe2f59d68a05447e624972e7c9094a62df
