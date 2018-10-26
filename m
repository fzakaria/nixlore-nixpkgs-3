From: "fym" <fym@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: mysql-5.7.23 on Mac OS 10.14
Date: Fri, 26 Oct 2018 18:12:27 +0000
Message-ID: <49174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/49174
X-GitHub-Login: fym
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

On updated Mac OS 10.14 with freshly installed nix via ```sh <(curl https://nixos.org/nix/install) --daemon``` the installation/build of mysql-5.7.23 fails.

### Steps to reproduce
```nix-env -i mysql-5.7.23```
## Technical details

Attached output of ```nix-env -i mysql-5.7.23``` [here](https://github.com/NixOS/nixpkgs/files/2520366/terminal-out.log)

> - system: `"x86_64-darwin"`
>  - host os: `Darwin 18.0.0, macOS 10.14`
>  - multi-user?: `yes`
>  - sandbox: `no`
>  - version: `nix-env (Nix) 2.1.3`
>  - channels(root): `"nixpkgs-19.03pre155767.8070a6333f3"`
>  - channels(fym): `""`
>  - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixpkgs`
>

---
GitHub: https://github.com/NixOS/nixpkgs/issues/49174
