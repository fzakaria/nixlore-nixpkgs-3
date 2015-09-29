From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] kibana: fix url and hash
Date: Tue, 29 Sep 2015 18:25:47 +0000
Message-ID: <10137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10137
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

the package now builds successfully on linux x86_64.

but i don't know if it's actual usable. i don't know the software and how to use it.

```
$ kibana
/nix/store/sdi8713i9av6rx4pkydggqyidp7mdc08-kibana-4.1.2/libexec/kibana/bin/kibana: Zeile 20: /nix/store/sdi8713i9av6rx4pkydggqyidp7mdc08-kibana-4.1.2/libexec/kibana/bin/../node/bin/node: No such file or directory
```

it seams it needs nodejs as a dependency.

build:

```
unpacking source archive /nix/store/kmx1sr29nnji0h76845qqj9r3n8b54f8-kibana-4.1.2-snapshot-linux-x86.tar.gz
source root is kibana-4.1.2-snapshot-linux-x86
patching sources
configuring
no configure script, doing nothing
building
no Makefile, doing nothing
installing
post-installation fixup
patching ELF executables and libraries in /nix/store/sdi8713i9av6rx4pkydggqyidp7mdc08-kibana-4.1.2
/nix/store/sdi8713i9av6rx4pkydggqyidp7mdc08-kibana-4.1.2/bin/kibana
not an ELF executable
```

@offlinehacker @rickynils

---
GitHub: https://github.com/NixOS/nixpkgs/pull/10137
base-commit: b02c07641b1fc697a5811aa090f9156231b6f11f
