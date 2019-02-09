From: "probitlabs" <probitlabs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Adding KDE's KTouch typing tutor
Date: Sat, 09 Feb 2019 16:42:44 +0000
Message-ID: <36984.c462059402@nixpkgs.nixlore.dev>
In-Reply-To: <36984@nixpkgs.nixlore.dev>
References: <36984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/36984#issuecomment-462059402
X-GitHub-Login: probitlabs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
[I] # echo $NIX_PATH; tree -L 2 ~/.nix-defexpr/ ~/.nix-defexpr/channels/ ~/.nix-defexpr/channels/nixos/
/root/.nix-defexpr/channels nixpkgs=/nix/var/nix/profiles/per-user/root/channels/nixos nixos-config=/etc/nixos/configuration.nix /nix/var/nix/profiles/per-user/root/channels

/root/.nix-defexpr/
└── channels -> /nix/var/nix/profiles/per-user/root/channels

/root/.nix-defexpr/channels/
├── binary-caches -> /nix/store/6vdzq3phgc5hbqqqnid8hpi2vgr6gq70-nixos-19.03pre168613.ffc604e5579/binary-caches
├── manifest.nix -> /nix/store/vimjcw15vp860qj81aspx43h95js23sz-env-manifest.nix
└── nixos -> /nix/store/6vdzq3phgc5hbqqqnid8hpi2vgr6gq70-nixos-19.03pre168613.ffc604e5579/nixos

/root/.nix-defexpr/channels/nixos/
├── COPYING
├── default.nix
├── doc
│   ├── coding-conventions.xml
│   ├── configuration.xml
│   ├── contributing.xml
│   ├── cross-compilation.xml
│   ├── default.nix
│   ├── functions
│   ├── functions.xml
│   ├── introduction.chapter.md
│   ├── languages-frameworks
│   ├── lib-function-docs.nix
│   ├── lib-function-locations.nix
│   ├── Makefile
│   ├── manual.xml
│   ├── meta.xml
│   ├── multiple-output.xml
│   ├── old
│   ├── overlays.xml
│   ├── overrides.css
│   ├── package-notes.xml
│   ├── platform-notes.xml
│   ├── quick-start.xml
│   ├── release-notes.xml
│   ├── reviewing-contributions.xml
│   ├── shell.nix
│   ├── stdenv.xml
│   ├── style.css
│   └── submitting-changes.xml
├── lib
│   ├── asserts.nix
│   ├── attrsets.nix
│   ├── customisation.nix
│   ├── debug.nix
│   ├── default.nix
│   ├── deprecated.nix
│   ├── fetchers.nix
│   ├── filesystem.nix
│   ├── fixed-points.nix
│   ├── generators.nix
│   ├── kernel.nix
│   ├── licenses.nix
│   ├── lists.nix
│   ├── meta.nix
│   ├── minver.nix
│   ├── modules.nix
│   ├── options.nix
│   ├── sources.nix
│   ├── strings.nix
│   ├── strings-with-deps.nix
│   ├── systems
│   ├── tests
│   ├── trivial.nix
│   ├── types.nix
│   ├── versions.nix
│   └── zip-int-bits.nix
├── maintainers
│   ├── maintainer-list.nix
│   └── scripts
├── nixos
│   ├── COPYING
│   ├── default.nix
│   ├── doc
│   ├── lib
│   ├── maintainers
│   ├── modules
│   ├── README
│   ├── release-combined.nix
│   ├── release.nix
│   ├── release-small.nix
│   └── tests
├── nixpkgs -> .
├── pkgs
│   ├── applications
│   ├── build-support
│   ├── common-updater
│   ├── data
│   ├── desktops
│   ├── development
│   ├── games
│   ├── misc
│   ├── os-specific
│   ├── servers
│   ├── shells
│   ├── stdenv
│   ├── test
│   ├── tools
│   └── top-level
├── programs.sqlite
├── README.md
└── svn-revision

35 directories, 61 files
```
