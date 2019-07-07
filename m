From: "ivan" <ivan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nomad: "Nomad UI is not available in this binary."
Date: Sun, 07 Jul 2019 06:59:14 +0000
Message-ID: <64410@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/64410
X-GitHub-Login: ivan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

nomad appears to be built without the UI.

### Steps to reproduce

On nixpkgs master:

```
nomad agent -dev
nomad ui
```

and observe your browser opening a page showing:

```
Nomad UI is not available in this binary. To get Nomad UI do one of the following:

Download an official release

Run
make release
to create your own release binaries.

Run
make dev-ui
to create a development binary with the UI.
```

## Technical details

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the
results.

 - system: `"x86_64-linux"`
 - host os: `Linux 4.19.57-hardened, NixOS, 19.09.git.a3a9b08 (Loris)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.2.2`
 - channels(root): `""`
 - nixpkgs: `/var/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/64410
