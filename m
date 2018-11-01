From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] pantheon: init at 5.0
Date: Thu, 01 Nov 2018 22:09:16 +0000
Message-ID: <48637.c435204069@nixpkgs.nixlore.dev>
In-Reply-To: <48637@nixpkgs.nixlore.dev>
References: <48637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48637#issuecomment-435204069
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48637&attempt_id=e13a94e8-2337-4497-a378-2cdf809ed31d)

Attempted: bamf, elementary.contractor, elementary.elementary-photos, elementary.elementary-terminal, elementary.gala, elementary.switchboard-plug-onlineaccounts, elementary.wingpanel, elementary.wingpanel-indicator-notifications, faba-icon-theme

Partial log (click to expand)
```
post-installation fixup
Wrapping program /nix/store/5cb648imi639nxcz3y0mmpirj7qhipwq-elementary-photos-2.6.1/bin/io.elementary.photos
Wrapping program /nix/store/5cb648imi639nxcz3y0mmpirj7qhipwq-elementary-photos-2.6.1/libexec/io.elementary.photos/video-thumbnailer
shrinking RPATHs of ELF executables and libraries in /nix/store/5cb648imi639nxcz3y0mmpirj7qhipwq-elementary-photos-2.6.1
shrinking /nix/store/5cb648imi639nxcz3y0mmpirj7qhipwq-elementary-photos-2.6.1/libexec/io.elementary.photos/.video-thumbnailer-wrapped
shrinking /nix/store/5cb648imi639nxcz3y0mmpirj7qhipwq-elementary-photos-2.6.1/bin/.io.elementary.photos-wrapped
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/5cb648imi639nxcz3y0mmpirj7qhipwq-elementary-photos-2.6.1/libexec  /nix/store/5cb648imi639nxcz3y0mmpirj7qhipwq-elementary-photos-2.6.1/bin
patching script interpreter paths in /nix/store/5cb648imi639nxcz3y0mmpirj7qhipwq-elementary-photos-2.6.1
checking for references to /build in /nix/store/5cb648imi639nxcz3y0mmpirj7qhipwq-elementary-photos-2.6.1...
```
