From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [20.03] installing tensorflow-gpu fails
Date: Fri, 24 Apr 2020 11:40:10 +0000
Message-ID: <85931@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/85931
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**

Tried to install `tensorflowWithCuda` from the `nixos-20.03` stable channel. Ended up with the following:

```
hash mismatch in fixed-output derivation '/nix/store/cpqk2vhw0glf4vrlj2b0828aa4barjfy-tensorflow-gpu-1.15.2-deps':
  wanted: sha256:1qygfcvvn9vysap9nk6xccxi9mgmzyxiywz6k456f811l1v70p2c
  got:    sha256:1hc0hd48znzwhwcnf23kl2i82hnpl12c7vkyjx7ji7zk9ldmpxsk
cannot build derivation '/nix/store/rbnw39v7fc28dqxk8in3awz4ii0y54i2-tensorflow-gpu-1.15.2.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/bbnw7k1db2cj80pvni0n2mllpb2kk4lq-python3.7-tensorflow-gpu-1.15.2.drv': 1 dependencies couldn't be built
```

**Notify maintainers**

@jyp @abbradar 

**Metadata**
 - system: `"x86_64-linux"`
 - host os: `Linux 4.19.97, NixOS, 20.03pre210300.05626cc86b8 (Markhor)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.2`
 - channels(root): `"nixos-20.03.1445.95b9c99f6d0"`
 - channels(stick): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/85931
