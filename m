From: "ptman" <ptman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Alertmanager behaviour changed on upgrade from 19.09 -> 20.03
Date: Tue, 21 Apr 2020 08:44:19 +0000
Message-ID: <85660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/85660
X-GitHub-Login: ptman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**

Prometheus Alertmanager just shows "Loading..." instead of providing the usual interface. Also grafana shows an error trying to fetch info from alertmanager.

**To Reproduce**

I upgraded from 19.09 -> 20.03.

**Expected behavior**

I would've expected alertmanager to continue working. Prometheus seems to work, and is much more complex.

**Additional context**

Found no errors in `journalctl -u alertmanager -e`

**Notify maintainers**

@benley @fpletz @globin 

**Metadata**
```
 - system: `"x86_64-linux"`
 - host os: `Linux 5.4.33, NixOS, 20.03.1424.e79d1e83f91 (Markhor)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.4`
 - channels(root): `"nixos-20.03.1424.e79d1e83f91"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/85660
