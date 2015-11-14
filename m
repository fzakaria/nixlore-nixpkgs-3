From: "lukego" <lukego@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Example in "NixOS VM Tests" wiki page not working
Date: Sat, 14 Nov 2015 20:19:14 +0000
Message-ID: <11026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11026
X-GitHub-Login: lukego
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

An example on the [NixOS VM Tests](https://nixos.org/wiki/NixOS_VM_tests) wiki page do not work for me:

```
$ nix-build nixos/tests/ -A nfs.driver
error: opening file ‘/etc/nixos/nixpkgs/nixos/tests/default.nix’: No such file or directory
```

(The first example does work.)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/11026
