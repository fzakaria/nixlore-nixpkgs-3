From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dbeaver: 5.1.4 -> 5.1.5 (18.03)
Date: Mon, 13 Aug 2018 02:06:40 +0000
Message-ID: <44959.c412391014@nixpkgs.nixlore.dev>
In-Reply-To: <44959@nixpkgs.nixlore.dev>
References: <44959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44959#issuecomment-412391014
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44959&attempt_id=64457bb2-827c-47e9-b874-b9a4b209c986)

Attempted: dbeaver

Partial log (click to expand)
```
glibPreFixupPhase
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/cz25srik0hclvcn7b569196jj86rzd2h-dbeaver-ce-5.1.5
shrinking /nix/store/cz25srik0hclvcn7b569196jj86rzd2h-dbeaver-ce-5.1.5/dbeaver/dbeaver
shrinking /nix/store/cz25srik0hclvcn7b569196jj86rzd2h-dbeaver-ce-5.1.5/dbeaver/plugins/org.eclipse.equinox.launcher.gtk.linux.x86_64_1.1.700.v20180518-1200/eclipse_1705.so
strip is /nix/store/k8b9hqv58dd1z0j4ikak24ykndcm91s6-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/cz25srik0hclvcn7b569196jj86rzd2h-dbeaver-ce-5.1.5/bin
patching script interpreter paths in /nix/store/cz25srik0hclvcn7b569196jj86rzd2h-dbeaver-ce-5.1.5
checking for references to /build in /nix/store/cz25srik0hclvcn7b569196jj86rzd2h-dbeaver-ce-5.1.5...
/nix/store/cz25srik0hclvcn7b569196jj86rzd2h-dbeaver-ce-5.1.5
```
