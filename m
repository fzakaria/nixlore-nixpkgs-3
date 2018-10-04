From: "jafonsor" <jafonsor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: spotify "login with facebook" unresponsive
Date: Thu, 04 Oct 2018 19:42:08 +0000
Message-ID: <47885@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/47885
X-GitHub-Login: jafonsor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Login with facebook button does nothing.


### Steps to reproduce

Open spotify with the command line (no spotify app is listed on kde dash).

```
~$ spotify
```



## Technical details

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the
results:

```
these paths will be fetched (0.05 MiB download, 0.28 MiB unpacked):
  /nix/store/kic17fw8wil74k04kzh3dha43izrr9j3-bash-interactive-4.4-p23-dev
copying path '/nix/store/kic17fw8wil74k04kzh3dha43izrr9j3-bash-interactive-4.4-p23-dev' from 'https://cache.nixos.org'...
 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.72, NixOS, 18.09beta621.c922e20b5d3 (Jellyfish)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.1.1`
 - channels(joao): `"nixos-19.03pre153701.46651b82b87"`
 - channels(root): `"nixos-18.09beta621.c922e20b5d3"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/47885
