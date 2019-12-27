From: "Br1ght0ne" <Br1ght0ne@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] emplace: 0.2.8 -> 0.2.10
Date: Fri, 27 Dec 2019 17:07:00 +0000
Message-ID: <76581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76581
X-GitHub-Login: Br1ght0ne
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
https://github.com/tversteeg/emplace/releases/tag/v0.2.9
https://github.com/tversteeg/emplace/releases/tag/v0.2.10

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Determined the impact on package closure size (by running `nix path-info -S` before and after)
```
/nix/store/gh4527ywcsiavricyb399dymsw5ph9m7-emplace-0.2.8	  29.8M
/nix/store/zzd7227m0f6i0y6cln1mj8m68zq1w64a-emplace-0.2.9     30.1M
/nix/store/4irn6v5iy6mp5sr4ci4r6lcrvpq3s133-emplace-0.2.10    30.1M
```
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
This change is [https://reviewable.io/review_button.svg](https://reviewable.io/reviews/nixos/nixpkgs/76581)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/76581
base-commit: c3d4998e416fd2704066d87461151bd2235471a8
