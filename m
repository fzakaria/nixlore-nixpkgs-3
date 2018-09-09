From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] watchexec: darwin support
Date: Sun, 09 Sep 2018 20:42:42 +0000
Message-ID: <46313.c419743621@nixpkgs.nixlore.dev>
In-Reply-To: <46313@nixpkgs.nixlore.dev>
References: <46313@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46313#issuecomment-419743621
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46313&attempt_id=4d75919e-bc12-4678-bcf0-a8344e13a705)

Attempted: watchexec

Partial log (click to expand)
```

installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/cfmdvyhd2gjyjddiya9hib7gb3k7q4qm-watchexec-1.9.0
shrinking /nix/store/cfmdvyhd2gjyjddiya9hib7gb3k7q4qm-watchexec-1.9.0/bin/watchexec
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/cfmdvyhd2gjyjddiya9hib7gb3k7q4qm-watchexec-1.9.0/bin
patching script interpreter paths in /nix/store/cfmdvyhd2gjyjddiya9hib7gb3k7q4qm-watchexec-1.9.0
checking for references to /build in /nix/store/cfmdvyhd2gjyjddiya9hib7gb3k7q4qm-watchexec-1.9.0...
/nix/store/cfmdvyhd2gjyjddiya9hib7gb3k7q4qm-watchexec-1.9.0
```
