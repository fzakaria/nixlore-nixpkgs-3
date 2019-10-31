From: "urkud" <urkud@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/gnupg: add dbus dependencies for gnome3 pinentry
Date: Thu, 31 Oct 2019 22:47:25 +0000
Message-ID: <72391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72391
X-GitHub-Login: urkud
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

`pinentry.gnome3` doesn't work without `gcr` in `dbus.packages`.

###### Things done

- [X] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS,
- Built on platform(s)
   - [X] NixOS
- [X] Tested that `pinentry` works after this change.
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

###### Notify maintainers

cc @globin

---
GitHub: https://github.com/NixOS/nixpkgs/pull/72391
base-commit: 39e559212716e200347c5af4aa09940ea55b13b4
