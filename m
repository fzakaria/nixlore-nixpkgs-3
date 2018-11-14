From: "alapshin" <alapshin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Jetbrains IDEs don't use user cursor theme
Date: Wed, 14 Nov 2018 09:31:14 +0000
Message-ID: <50344@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/50344
X-GitHub-Login: alapshin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Android Studio doesn't use user's cursor theme.
For example, I have Breeze cursor theme selected in KDE settings but Android studio uses some default theme instead.

I tired different gtk apps (firefox, gimp), different Jetbrains IDEs (idea, pycharm) and even steam (since it also uses FHS environment). All of them respect user's cursor theme.

Android Stuido build downloaded from Google site also respects user's cursor theme.


### Steps to reproduce

1. Change cursor theme to something other than default
2. Launch Android Studio
3. Move cursor inside Android Studio window. It changes to default one.


## Technical details
```
- system: `"x86_64-linux"`
- host os: `Linux 4.14.79, NixOS, 19.03pre158246.6141939d6e0 (Koi)`
- multi-user?: `yes`
- sandbox: `yes`
- version: `nix-env (Nix) 2.1.3`
- channels(root): `"nixos-19.03pre158246.6141939d6e0"`
- nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/50344
