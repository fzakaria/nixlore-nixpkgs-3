From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] deepin.deepin-gtk-theme: 17.10.5 -> 17.10.6
Date: Tue, 20 Mar 2018 06:54:50 +0000
Message-ID: <37414.c374494660@nixpkgs.nixlore.dev>
In-Reply-To: <37414@nixpkgs.nixlore.dev>
References: <37414@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37414#issuecomment-374494660
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37414&attempt_id=79ea3e3a-463e-4617-8aca-34077f0e14de)

Attempted: deepin.deepin-gtk-theme

Partial log (click to expand)
```
install flags: install SHELL=/nix/store/3gg2p6n4kv2f0lsxd41f5iz1ivkbzyzr-bash-4.4-p19/bin/bash PREFIX=\$\(out\)
mkdir -p /nix/store/al1xvivrk6y4cndpmhsg5p9lwg9ckpn1-deepin-gtk-theme-17.10.6/share/themes
cp -r deepin /nix/store/al1xvivrk6y4cndpmhsg5p9lwg9ckpn1-deepin-gtk-theme-17.10.6/share/themes/
cp -r deepin-dark /nix/store/al1xvivrk6y4cndpmhsg5p9lwg9ckpn1-deepin-gtk-theme-17.10.6/share/themes/
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/al1xvivrk6y4cndpmhsg5p9lwg9ckpn1-deepin-gtk-theme-17.10.6
strip is /nix/store/3zq400fri5dv7d30lpxlqm2v9y1iis6j-binutils-2.28.1/bin/strip
patching script interpreter paths in /nix/store/al1xvivrk6y4cndpmhsg5p9lwg9ckpn1-deepin-gtk-theme-17.10.6
checking for references to /build in /nix/store/al1xvivrk6y4cndpmhsg5p9lwg9ckpn1-deepin-gtk-theme-17.10.6...
/nix/store/al1xvivrk6y4cndpmhsg5p9lwg9ckpn1-deepin-gtk-theme-17.10.6
```
