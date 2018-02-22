From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] awsebcli: 3.12.2 -> 3.12.3
Date: Thu, 22 Feb 2018 07:46:16 +0000
Message-ID: <35315.c367594263@nixpkgs.nixlore.dev>
In-Reply-To: <35315@nixpkgs.nixlore.dev>
References: <35315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35315#issuecomment-367594263
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35315&attempt_id=517811e3-5c9a-4443-b521-396532836f26)

Partial log (click to expand)
```
/build/awsebcli-3.12.3
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/85kpw9sbwivb41nmhc0hijv6bi7z74zd-awsebcli-3.12.3
strip is /nix/store/lvx1acn1ig1j2km8jds5x3ggh3f2wa8v-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/85kpw9sbwivb41nmhc0hijv6bi7z74zd-awsebcli-3.12.3/lib  /nix/store/85kpw9sbwivb41nmhc0hijv6bi7z74zd-awsebcli-3.12.3/bin
patching script interpreter paths in /nix/store/85kpw9sbwivb41nmhc0hijv6bi7z74zd-awsebcli-3.12.3
checking for references to /build in /nix/store/85kpw9sbwivb41nmhc0hijv6bi7z74zd-awsebcli-3.12.3...
wrapping `/nix/store/85kpw9sbwivb41nmhc0hijv6bi7z74zd-awsebcli-3.12.3/bin/eb'...
wrapping `/nix/store/85kpw9sbwivb41nmhc0hijv6bi7z74zd-awsebcli-3.12.3/bin/ebp'...
/nix/store/85kpw9sbwivb41nmhc0hijv6bi7z74zd-awsebcli-3.12.3
```
