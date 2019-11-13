From: "sir4ur0n" <sir4ur0n@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Upgrade OpenJDK to 13
Date: Wed, 13 Nov 2019 10:22:21 +0000
Message-ID: <73330@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/73330
X-GitHub-Login: sir4ur0n
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
The current [OpenJDK version](https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/compilers/openjdk/default.nix) is 12 (GA) while the 13 (GA) was [released on the 2019-09-17](https://openjdk.java.net/projects/jdk/13/).

It would be great to provide the 13 version.

**Expected behavior**
The default is OpenJDK13, or at least, the version 13 is available somewhere (e.g. as package `openjdk13`).

**Additional context**
JDK 13 provides several useful changes, including an improved switch syntax, a better GC, and a [major fix on HttpClient](https://bugs.openjdk.java.net/browse/JDK-8221395).

**Metadata**
Please run `nix run nixpkgs.nix-info -c nix-info -m` and paste the result.
```
$ nix run nixpkgs.nix-info -c nix-info -m
nix: src/libexpr/attr-set.hh:54: void nix::Bindings::push_back(const nix::Attr&): Assertion `size_ < capacity_' failed.
[1]    22771 abort (core dumped)  nix run nixpkgs.nix-info -c nix-info -m
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/73330
