From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Meson does not set rpath for non-pkg-config dependencies
Date: Sun, 15 Jul 2018 00:35:24 +0000
Message-ID: <43546@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/43546
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When a dependency is found using `compiler.find_library`, meson will not add it to the rpath.

[Upstream issue](https://github.com/mesonbuild/meson/issues/3882)

#### Affected packages
- [x] pulseeffects

---
GitHub: https://github.com/NixOS/nixpkgs/issues/43546
