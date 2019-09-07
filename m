From: "jollheef" <jollheef@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Request: Update v8 to 7.6.48+
Date: Sat, 07 Sep 2019 23:35:11 +0000
Message-ID: <68290@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/68290
X-GitHub-Login: jollheef
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hello,

I'm working on the packaging of [frida](https://github.com/frida/frida) for Nix, and one of the frida projects (frida-gum) requires the newer v8 ([version: '>=7.6.48'](https://github.com/frida/frida-gum/blob/186435fe16abebd0cf445b334e37dd4e046a3820/meson.build#L248)).
```
Dependency v8-7.0 found: NO (tried pkgconfig)
```
Unfortunately, it appears non-trivial to update – I tried to run update.sh on default.nix, but the result was not built successfully.

cc v8 maintainers: @cstrahan @proglodyte @matthewbauer

---
GitHub: https://github.com/NixOS/nixpkgs/issues/68290
