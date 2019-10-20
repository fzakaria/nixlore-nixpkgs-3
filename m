From: "regadas" <regadas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: graalvm: build error
Date: Sun, 20 Oct 2019 21:24:17 +0000
Message-ID: <71471@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/71471
X-GitHub-Login: regadas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
```
installing 'graal-19.1.1'
error: while evaluating the attribute 'postPatch' of the derivation 'graal-19.1.1' at /nix/store/9lsn5ss30fq5nhk
3n4zacyqh3izgxg0l-nixpkgs-20.03pre197053.d08a7431561/nixpkgs/pkgs/stdenv/generic/make-derivation.nix:191:11:
while evaluating the attribute 'cc.cc.version' at /nix/store/9lsn5ss30fq5nhk3n4zacyqh3izgxg0l-nixpkgs-20.03pre19
7053.d08a7431561/nixpkgs/pkgs/build-support/cc-wrapper/default.nix:102:10:
attribute 'version' missing, at /nix/store/9lsn5ss30fq5nhk3n4zacyqh3izgxg0l-nixpkgs-20.03pre197053.d08a7431561/n
ixpkgs/pkgs/development/compilers/graalvm/default.nix:321:83
```

**To Reproduce**
`nix-env -iA nixpkgs.graalvm8 --show-trace`

**Metadata**

```
 - system: `"x86_64-darwin"`
 - host os: `Darwin 19.0.0, macOS 10.15`
 - multi-user?: `no`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.3.1`
 - channels(regadas): `"home-manager, nixpkgs-20.03pre197053.d08a7431561"`
```

@volth @hlolli

---
GitHub: https://github.com/NixOS/nixpkgs/issues/71471
