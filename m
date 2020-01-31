From: "romildo" <romildo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] canta-theme: init at 2020-01-31
Date: Fri, 31 Jan 2020 17:57:41 +0000
Message-ID: <78964@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78964
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Add [canta-theme](https://github.com/vinceliuice/Canta-theme), a flat Material Design theme for GTK 3, GTK 2 and Gnome-Shell which supports GTK 3 and GTK 2 based desktop environments like Gnome, Unity, Budgie, Pantheon, XFCE, Mate, etc.

![screenshot1](https://user-images.githubusercontent.com/1217934/73562436-e8eea500-4439-11ea-93fa-666623265fc2.png)
![screenshot2](https://user-images.githubusercontent.com/1217934/73562440-e9873b80-4439-11ea-97db-f4779fec95aa.jpeg)
![screenshot3](https://user-images.githubusercontent.com/1217934/73562441-e9873b80-4439-11ea-9f8d-39487bff6222.jpeg)
![screenshot4](https://user-images.githubusercontent.com/1217934/73562442-ea1fd200-4439-11ea-8ece-5ad86072f040.jpeg)
![screenshot5](https://user-images.githubusercontent.com/1217934/73562445-ea1fd200-4439-11ea-8abf-217c2585f83e.jpeg)

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/78964
base-commit: aada254bc83c8fad116af6f1beada261e3885aba
