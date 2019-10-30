From: "evax" <evax@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: USB WWAN network-manager connection fails to start
Date: Wed, 30 Oct 2019 21:48:51 +0000
Message-ID: <72330@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/72330
X-GitHub-Login: evax
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
The network-manager fails to start a previously working 3G network connection using an USB dongle since the update to 19.09.

**To Reproduce**
1. Connect the dongle
2. Wait for the connection to appear in the network-manager list
3. Try to initiate the connection

**Expected behavior**
The connection should start

**Additional context**
The connection fails to start with the following error: `error starting PPP: Could not find "pppd" binary`

**Metadata**
```
 - system: `"x86_64-linux"`
 - host os: `Linux 5.3.7, NixOS, 19.09.976.c75de8bc12c (Loris)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3`
 - channels(thomas): `"unstable-20.03pre198214.4cd2cb43fb3"`
 - channels(root): `"nixos-19.09.976.c75de8bc12c"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/72330
