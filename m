From: "pmiddend" <pmiddend@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: cool-retro-term doesn't start
Date: Fri, 21 Jun 2019 14:07:38 +0000
Message-ID: <63619@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/63619
X-GitHub-Login: pmiddend
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

```
nix-shell -p cool-retro-term --run cool-retro-term

QQmlApplicationEngine failed to load component
qrc:/main.qml:24 module "QtGraphicalEffects" is not installed

Cannot load QML interface
```

## Technical details

 - system: `"x86_64-linux"`
 - host os: `Linux 4.19.51, NixOS, 19.09pre182971.a1dd419c1ff (Loris)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.2.2`
 - channels(philipp): `""`
 - channels(root): `"nixos-19.09pre182971.a1dd419c1ff"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/63619
