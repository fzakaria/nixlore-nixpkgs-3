From: "wamserma" <wamserma@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: signal-cli missing dependency: junixsocket
Date: Wed, 18 Mar 2020 22:35:52 +0000
Message-ID: <82890@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/82890
X-GitHub-Login: wamserma
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**

`signal-cli -u MYNUMBER daemon` should start the daemon but states junixsocket is missing.

**To Reproduce**
Steps to reproduce the behavior:
1. register a number with signal-cli, see https://gist.github.com/wamserma/5889730d80de23db680cc56689196acb
2. run `signal-cli -u YOUR_NUMBER daemon' 

**Expected behavior**
The daemon starts.

related: https://github.com/NixOS/nixpkgs/issues/82889

**Metadata**
```
 - system: `"x86_64-linux"`
 - host os: `Linux 4.19.109, NixOS, 19.09.2260.3b9b10e49be (Loris)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.3`
 - channels(root): `"nixos-19.09.2260.3b9b10e49be, unstable-20.09pre215333.42f0be81ae0"`
 - channels(markus): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute: junixsocket signal-cli
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/82890
