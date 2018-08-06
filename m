From: "makefu" <makefu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: blueman-applet missing icons
Date: Mon, 06 Aug 2018 10:48:47 +0000
Message-ID: <44548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/44548
X-GitHub-Login: makefu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

the `blueman-applet` GUI from the `blueman` package only shows half of the icons correctly, the rest is shown as `missing icon`:
![broken icons]( https://paste.krebsco.de/TWvUnh2u/+inline )

### Steps to reproduce
install via `configuration.nix`
```nix
environment.systemPackages = [ pkgs.blueman ]
```
start via:
```console
$ blueman-applet
```



## Technical details
 - system: `"x86_64-linux"`
 - host os: `Linux 4.16.17, stockholm/NixOS, 18.08.git.makefu-simple-vm-5830-g54990bce-dirty@x/18.03.git.14946ec (Impala)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.1pre6148_a4aac7f`
 - channels(root): `""`
 - nixpkgs: `/var/src/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/44548
