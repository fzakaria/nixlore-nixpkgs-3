From: "afldcr" <afldcr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] polybar: init at 3.0.4
Date: Sat, 28 Jan 2017 02:52:18 +0000
Message-ID: <22222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22222
X-GitHub-Login: afldcr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Polybar is a nice X11 status bar in the vein of i3bar or xmobar.

https://github.com/jaagr/polybar

Ignore the source branch name-- this developer moves fairly quickly :)

##### Reviewed points

- [ ] package path fits guidelines
- [ ] package name fits guidelines
- [ ] package version fits guidelines
- [ ] package build on ARCHITECTURE
- [ ] executables tested on ARCHITECTURE
- [ ] `meta.description` is set and fits guidelines
- [ ] `meta.license` fits upstream license
- [ ] `meta.platforms` is set
- [ ] `meta.maintainers` is set
- [ ] build time only dependencies are declared in `nativeBuildInputs`
- [ ] source is fetched using the appropriate function
- [ ] phases are respected
- [ ] patches that are remotely available are fetched with `fetchpatch`

##### Possible improvements

- [ ] Is there an easier way to maintain optional dependencies?
- [ ] Is there any way to read the `config.environment` setting on NixOS?

##### Comments

---
GitHub: https://github.com/NixOS/nixpkgs/pull/22222
base-commit: 3bdfd756810461618372fdba6e75b9229f09f7cc
