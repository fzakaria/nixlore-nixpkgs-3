From: "mpickering" <mpickering@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: qtwebengine does not build on darwin
Date: Tue, 13 Mar 2018 20:55:53 +0000
Message-ID: <36932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/36932
X-GitHub-Login: mpickering
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

`qtwebengine` fails just after successfully configuring with error message 

```
Using Xcode version , but at least version 7.3 is required to build Qt WebEngine.
QtWebEngine will not be built.
```

I've fixed quite a few of the `Qt` issues recently on darwin but this one is out of my depth. Can anyone help?

### Steps to reproduce

```
nix-shell -p qt5.qtwebengine
```


## Technical details
```
 - system: `"x86_64-darwin"`
 - host os: `Darwin 16.7.0, macOS 10.12.6`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 1.11.15`
 - channels(matt): `""`
 - channels(root): `"nixpkgs-18.03pre118061.69607d7662"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/36932
