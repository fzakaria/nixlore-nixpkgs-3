From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] powershell: 6.1.0 -> 6.1.1
Date: Fri, 23 Nov 2018 22:45:53 +0000
Message-ID: <50966.c441326474@nixpkgs.nixlore.dev>
In-Reply-To: <50966@nixpkgs.nixlore.dev>
References: <50966@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50966#issuecomment-441326474
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50966&attempt_id=6bc9d386-5a9f-43c8-b03d-7abfb4d669aa)

Attempted: powershell

Partial log (click to expand)
```
  libstdc++.so.6 -> found: /nix/store/rgs0rl2nr5icn0c46396drqdf9267dj3-gcc-7.3.0-lib/lib/libstdc++.so.6
setting RPATH to: /nix/store/rgs0rl2nr5icn0c46396drqdf9267dj3-gcc-7.3.0-lib/lib
searching for dependencies of /nix/store/lnwj0iwfd8qkykpxkl4q8ahs1dy6d3b1-powershell-6.1.1/share/powershell/libhostfxr.so
  libstdc++.so.6 -> found: /nix/store/rgs0rl2nr5icn0c46396drqdf9267dj3-gcc-7.3.0-lib/lib/libstdc++.so.6
setting RPATH to: /nix/store/rgs0rl2nr5icn0c46396drqdf9267dj3-gcc-7.3.0-lib/lib
searching for dependencies of /nix/store/lnwj0iwfd8qkykpxkl4q8ahs1dy6d3b1-powershell-6.1.1/share/powershell/libsos.so
  libmscordaccore.so -> found: /nix/store/lnwj0iwfd8qkykpxkl4q8ahs1dy6d3b1-powershell-6.1.1/share/powershell/libmscordaccore.so
  libstdc++.so.6 -> found: /nix/store/rgs0rl2nr5icn0c46396drqdf9267dj3-gcc-7.3.0-lib/lib/libstdc++.so.6
setting RPATH to: /nix/store/lnwj0iwfd8qkykpxkl4q8ahs1dy6d3b1-powershell-6.1.1/share/powershell:/nix/store/rgs0rl2nr5icn0c46396drqdf9267dj3-gcc-7.3.0-lib/lib
/nix/store/lnwj0iwfd8qkykpxkl4q8ahs1dy6d3b1-powershell-6.1.1
```
