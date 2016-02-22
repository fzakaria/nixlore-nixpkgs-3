From: "CMCDragonkai" <CMCDragonkai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: KDE5 Cannot download kde-l10n-ca-15.04.3.tar.xz from any mirror
Date: Mon, 22 Feb 2016 06:24:29 +0000
Message-ID: <13359@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/13359
X-GitHub-Login: CMCDragonkai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On the latest 15.09, running this:

```
environment.systemPackages = with pkgs; [...] ++ builtins.filter lib.isDerivation (builtins.attrValues kdeApps_stable);
```

Doesn't work because of kde-l10n-ca-15.04.3.tar.xz.

No mirrors work. Tried it several times over different days, I think the source urls might need to be updated.

@ttuegel

---
GitHub: https://github.com/NixOS/nixpkgs/issues/13359
