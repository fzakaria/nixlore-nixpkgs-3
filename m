From: "jluttine" <jluttine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Gimp: Unable to locate theme engine in module_path: "adwaita",
Date: Sat, 04 May 2019 15:10:21 +0000
Message-ID: <60918@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/60918
X-GitHub-Login: jluttine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

I ran gimp from terminal and noticed that it prints out following warnings:

```
(.gimp-2.10-wrapped_:26825): Gtk-WARNING **: 18:07:38.285: Unable to locate theme engine in module_path: "adwaita",
```

I don't see anything clearly broken in the UI, but just thought that probably this is some issue that could be fixed.


### Steps to reproduce

Run Gimp from a terminal.


## Technical details

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the
results.

```
$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 4.19.36, NixOS, 19.09.git.3d081ed (Loris)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.2.2`
 - nixpkgs: `/etc/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/60918
