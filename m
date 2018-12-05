From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Don't substitute packages in comments
Date: Wed, 05 Dec 2018 16:00:13 +0000
Message-ID: <51574@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/51574
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

so commenting out works.

```
[root@atomic:~]# nixos-rebuild switch
building Nix...
building the system configuration...
error: attribute 'php56' missing, at /root/nixos/machines/atomic/configuration.nix:150:27
(use '--show-trace' to show detailed location information)
```

Not sure if this is a problem of Nix. Feel free to move the issue.

### Steps to reproduce

![screenshot from 2018-12-05 16-54-51](https://user-images.githubusercontent.com/91113/49525674-90139300-f8ae-11e8-997b-3539be158cc6.png)


## Technical details

 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.84, NixOS, 18.09.1446.db561c90ef3 (Jellyfish)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.1.3`
 - channels(root): `"nixos-18.09.1446.db561c90ef3"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/51574
