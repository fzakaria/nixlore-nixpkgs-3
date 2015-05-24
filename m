From: "magnetophon" <magnetophon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: system.copySystemConfiguration = true; is broken
Date: Sun, 24 May 2015 18:31:18 +0000
Message-ID: <7974@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/7974
X-GitHub-Login: magnetophon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

when I have it in my config, I get:

building Nix...
building the system configuration...
these derivations will be built:
  /nix/store/mjbzg37h0bbmx3q1frvpi8zs9yqdd0cm-nixos-15.06.git.5b27d9bM.drv
building path(s) ‘/nix/store/nszq7y1qshvlys6nsb8z2cf0kmpkwdid-nixos-15.06.git.5b27d9bM’
cp: cannot stat '/etc/nixos/configuration.nix': No such file or directory
builder for ‘/nix/store/mjbzg37h0bbmx3q1frvpi8zs9yqdd0cm-nixos-15.06.git.5b27d9bM.drv’ failed with exit code 1
error: build of ‘/nix/store/mjbzg37h0bbmx3q1frvpi8zs9yqdd0cm-nixos-15.06.git.5b27d9bM.drv’ failed

same happens on 14.12.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/7974
