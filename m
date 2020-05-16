From: "uzytkownik" <uzytkownik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Add hooks for snapshots in tarsnap
Date: Sat, 16 May 2020 18:33:25 +0000
Message-ID: <87970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/87970
X-GitHub-Login: uzytkownik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
Currently tarsnap assumes that I want to have a backup of live system. However it would be nice to have a hooks to:

- Create snapshot of zfs/btrfs
- Replace paths to snapshot with non-snapshot ones (`-s`)

**Notify maintainers**
@thoughtpolice @roconnor 

**Metadata**
```
copying path '/nix/store/b4kbdvdyb80r57jhx7665117k75v4jrl-stdenv-linux' from 'https://cache.nixos.org'...
 - system: `"x86_64-linux"`
 - host os: `Linux 5.4.41, NixOS, 20.03.1879.91cdcf31357 (Markhor)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.4`
 - channels(root): `"nixos-20.03.1879.91cdcf31357"`
 - channels(mpiechotka): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

```

Maintainer information:
```yaml
module: tarsnap.nix
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/87970
