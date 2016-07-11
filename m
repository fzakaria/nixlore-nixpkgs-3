From: "kragniz" <kragniz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] fish: 2.3.0 -> 2.3.1
Date: Mon, 11 Jul 2016 04:45:16 +0000
Message-ID: <16855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16855
X-GitHub-Login: kragniz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Things done
- [ ] Tested using sandboxing
  ([nix.useChroot](http://nixos.org/nixos/manual/options.html#opt-nix.useChroot) on NixOS,
    or option `build-use-chroot` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
  - [x] NixOS
  - [ ] OS X
  - [ ] Linux
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
```
[nix-shell:~/git/nixpkgs]$ fish


        　　(＾ヽ--△<＾)
        　 /　　　　　~▽
        　士　0　o　0 士
        　 メ ＿＿＿ メ
        　　　/ へ\`-L、
           (~(　し′｜ ）
             かわいい


~/g/nixpkgs $ 


[nix-shell:~/git/nixpkgs]$ fish --version
fish, version 2.3.1
```

---
GitHub: https://github.com/NixOS/nixpkgs/pull/16855
base-commit: 0f96c690261561675445f3ef4b383f8d8b0ff0f7
