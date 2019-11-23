From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Document how gtk themes and propagatedUserEnvPkgs work
Date: Sat, 23 Nov 2019 15:22:49 +0000
Message-ID: <73967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/73967
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

One of the things that confuses me on NixOS desktop is that I can make gtk themes available to XFCE using:

```
environment.systemPackages = with pkgs; [
  gnome-themes-standard
];
```

This doesn't seem to be documented anywhere, and I also don't understand how it works.

Does `propagatedUserEnvPkgs` play a role here? That functionality, too, seems completely undocumented.

Both these things should be described in the nixpkgs or NixOS manual.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/73967
