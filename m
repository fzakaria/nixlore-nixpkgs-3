From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Nix 2.1 on 18.09
Date: Thu, 06 Sep 2018 19:35:38 +0000
Message-ID: <46192.c419215556@nixpkgs.nixlore.dev>
In-Reply-To: <46192@nixpkgs.nixlore.dev>
References: <46192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46192#issuecomment-419215556
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46192&attempt_id=4c361470-8e9b-4f05-9f92-f7516fb86901)

Attempted: nix, nix-plugins

Partial log (click to expand)
```
-- Installing: /nix/store/wl2wi7spb5i44mi88mz6vmlh15k814dh-nix-plugins-5.0.0/lib/nix/plugins/libnix-extra-builtins.so
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/wl2wi7spb5i44mi88mz6vmlh15k814dh-nix-plugins-5.0.0
shrinking /nix/store/wl2wi7spb5i44mi88mz6vmlh15k814dh-nix-plugins-5.0.0/lib/nix/plugins/libnix-extra-builtins.so
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/wl2wi7spb5i44mi88mz6vmlh15k814dh-nix-plugins-5.0.0/lib
patching script interpreter paths in /nix/store/wl2wi7spb5i44mi88mz6vmlh15k814dh-nix-plugins-5.0.0
checking for references to /build in /nix/store/wl2wi7spb5i44mi88mz6vmlh15k814dh-nix-plugins-5.0.0...
/nix/store/7szlyb3imw7gdy7c270s9s56wgcf1ab7-nix-2.1.1
/nix/store/wl2wi7spb5i44mi88mz6vmlh15k814dh-nix-plugins-5.0.0
```
