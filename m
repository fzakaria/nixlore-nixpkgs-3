From: "NeQuissimus" <NeQuissimus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] cryptodev: 1.8 -> 1.9
Date: Sun, 23 Jul 2017 15:05:33 +0000
Message-ID: <27583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27583
X-GitHub-Login: NeQuissimus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
Update for kernels >= 4.10
The download location seems offline.

###### Things done

Please check what applies. Note that these are not hard requirements but mereley serve as information for reviewers.

- [X] Tested using sandboxing
  ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS,
    or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
   - [X] NixOS
   - [ ] macOS
   - [ ] Linux
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [X] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

Nox review:

```
[...]
Result in /tmp/nox-review-48bn2dud
total 36
lrwxrwxrwx 1 nequi users 72 Jul 23 11:07 result -> /nix/store/ysgxpx3c78dcavjrs9nggb9fr7k84vbp-cryptodev-linux-1.9-3.10.105
lrwxrwxrwx 1 nequi users 70 Jul 23 11:07 result-2 -> /nix/store/g5dkn5g0ydr15g8shv2wqf8f3rr5ifgn-cryptodev-linux-1.9-4.12.3
lrwxrwxrwx 1 nequi users 70 Jul 23 11:07 result-3 -> /nix/store/kr3syqa4cvl3wsgkrx3wdqr4jai2wjkr-cryptodev-linux-1.9-3.18.0
lrwxrwxrwx 1 nequi users 70 Jul 23 11:07 result-4 -> /nix/store/c5pndbl6rc5axh681fz995iizwv1wdkp-cryptodev-linux-1.9-4.12.3
lrwxrwxrwx 1 nequi users 70 Jul 23 11:07 result-5 -> /nix/store/kr3syqa4cvl3wsgkrx3wdqr4jai2wjkr-cryptodev-linux-1.9-3.18.0
lrwxrwxrwx 1 nequi users 70 Jul 23 11:07 result-6 -> /nix/store/3r8rj80msknbc8jk6lywhdz2xgkigvhj-cryptodev-linux-1.9-4.9.39
lrwxrwxrwx 1 nequi users 70 Jul 23 11:07 result-7 -> /nix/store/0szpdcyk5pp3rz4q2lljr65cad6pvhzf-cryptodev-linux-1.9-4.4.78
lrwxrwxrwx 1 nequi users 70 Jul 23 11:07 result-8 -> /nix/store/f69wx81l5w54bi8hd5lhrcg8vrmh8l8g-cryptodev-linux-1.9-4.12.2
lrwxrwxrwx 1 nequi users 70 Jul 23 11:07 result-9 -> /nix/store/g5dkn5g0ydr15g8shv2wqf8f3rr5ifgn-cryptodev-linux-1.9-4.12.3
```

---
GitHub: https://github.com/NixOS/nixpkgs/pull/27583
base-commit: 26cf940da87e5f1059d90e7bcd63c22f819421b3
