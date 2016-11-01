From: "romildo" <romildo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] lumina: init at 1.1.0-p1
Date: Tue, 01 Nov 2016 19:12:56 +0000
Message-ID: <20063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20063
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Add the [Lumina Desktop Environment](https://lumina-desktop.org/) to NixOS.

> The Lumina® Desktop Environment is a lightweight system interface designed for use on any Unix-like operating system. Lumina® is based on using plugins, which allows the entire interface to be arranged by each individual user as desired. A system wide default layout is also included, and is configurable by the system administrator. This allows every system (or user session) to be designed to maximize the individual user's productivity. (View some examples)
> 
> The Lumina® desktop developers understand that the point of a computer system is to run applications, so Lumina® was designed to require as few system dependencies/requirements as possible. This allows it to be used to revitalize older systems or to allow the user to run applications that may need a higher percentage of the system resources than were previously available with other desktop environments.
> 
> All of this results in a very lightweight, customizable, and smooth desktop experience with minimal system overhead.

###### Things done

- [x] Tested using sandboxing
  ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS,
    or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] OS X
   - [ ] Linux
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

Tested on a virtual machine with a minimal configuration file.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/20063
base-commit: fac1168816a132694a3f21f2e00654f69ab44e5f
