From: "romildo" <romildo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: scilab-bin: error while loading shared library libstdc++.so.6
Date: Thu, 03 Oct 2019 11:45:16 +0000
Message-ID: <70319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/70319
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**

When trying to run scilab (from the `scilab-bin` package) on NixOS unstable I am getting the error:

```
$ scilab
scilab-bin: error while loading shared libraries: libstdc++.so.6: cannot open shared object file: No such file or directory
```

**Metadata**
 - system: `"x86_64-linux"`
 - host os: `Linux 5.3.1, NixOS, 20.03pre194293.2436c27541b (Markhor)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3`
 - channels(root): `"nixos-20.03pre194293.2436c27541b"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/70319
