From: "yegle" <yegle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Version bump request: altair-2.0
Date: Tue, 15 May 2018 20:20:22 +0000
Message-ID: <40569@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/40569
X-GitHub-Login: yegle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
https://altair-viz.github.io/ recently released 2.0 and I'm hoping to get an updated version.

While you are at it, could we also get `vega_datasets` in nixpkgs?

### Steps to reproduce



## Technical details

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the
results.
$ nix-shell -p nix-info --run "nix-info -m"
these paths will be fetched (0.00 MiB download, 0.00 MiB unpacked):
  /nix/store/iz6is2lssv9myy46750s69n1ihca37m3-nix-info
copying path '/nix/store/iz6is2lssv9myy46750s69n1ihca37m3-nix-info' from 'https://cache.nixos.org'...
 - system: `"x86_64-linux"`
 - host os: `Linux 4.9.0-6-amd64, Debian GNU/Linux, noversion`
 - multi-user?: `no`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.0.2`
 - channels(ych): `"nixpkgs-18.09pre140156.0e6fb50954b"`
 - nixpkgs: `$HOME/.nix-defexpr/channels/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/40569
