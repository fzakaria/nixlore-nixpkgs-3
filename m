From: "eoli3n" <eoli3n@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Anbox not working : session-manager, network connectivity
Date: Wed, 05 Feb 2020 09:58:13 +0000
Message-ID: <79258@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/79258
X-GitHub-Login: eoli3n
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
Running anbox session-manager just hangs showing nothing

**To Reproduce**
```
{
  virtualisation.anbox.enable = true;
}
```
Rebuild then reboot
Run
```
anbox session-manager
```

**Expected behavior**
Showing session-manager

**Metadata**
```
these paths will be fetched (0.05 MiB download, 0.28 MiB unpacked):
  /nix/store/h3iim69ysaha4v7lgk6s26i57vmwffaw-bash-interactive-4.4-p23-dev
copying path '/nix/store/h3iim69ysaha4v7lgk6s26i57vmwffaw-bash-interactive-4.4-p23-dev' from 'https://cache.nixos.org'...
 - system: `"x86_64-linux"`
 - host os: `Linux 4.19.100, NixOS, 20.03pre211190.a21c2fa3ea2 (Markhor)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.2`
 - channels(root): `"nixos-20.03pre211190.a21c2fa3ea2"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module: virtualisation.anbox
```

I will create a wiki page for this

---
GitHub: https://github.com/NixOS/nixpkgs/issues/79258
