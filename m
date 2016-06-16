From: "Mayeu" <Mayeu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] owncloud-client: 2.1.1 -> 2.2.1
Date: Thu, 16 Jun 2016 17:25:52 +0000
Message-ID: <16275@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16275
X-GitHub-Login: Mayeu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Things done
- [x] Tested using sandboxing
  ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS,
    or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)

Used: `nix-env --option build-use-sandbox true -f . -iA owncloud-client` for installing.
- Built on platform(s)
  - [x] NixOS
  - [ ] OS X
  - [ ] Linux
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`

```
$ nix-shell -p nox --run "nox-review wip --against master"
Building in /run/user/1000/nox-review-323c91lv: owncloudclient
/nix/store/pzbh9yn77iw59fbdxk51y9qhxl7lrxw9-owncloud-client-2.2.1
Result in /run/user/1000/nox-review-323c91lv
total 0
lrwxrwxrwx 1 m users 65 Jun 16 19:22 result -> /nix/store/pzbh9yn77iw59fbdxk51y9qhxl7lrxw9-owncloud-client-2.2.1
```
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/16275
base-commit: c5faa7c83d33a736f2e589ba464fd5f57fbd31bb
