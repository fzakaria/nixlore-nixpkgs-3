From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] powershell: 6.1.0 -> 6.1.1
Date: Fri, 23 Nov 2018 23:53:17 +0000
Message-ID: <50966.c441330820@nixpkgs.nixlore.dev>
In-Reply-To: <50966@nixpkgs.nixlore.dev>
References: <50966@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50966#issuecomment-441330820
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50966&attempt_id=a0d275b3-04be-4b66-822c-fb0c16c95986)

Attempted: powershell

Partial log (click to expand)
```
  libcurl.so.4 -> found: /nix/store/cbcxzibqf1ljyw5v902qyccqwr0r8515-curl-7.62.0/lib/libcurl.so.4
  libstdc++.so.6 -> found: /nix/store/rgs0rl2nr5icn0c46396drqdf9267dj3-gcc-7.3.0-lib/lib/libstdc++.so.6
setting RPATH to: /nix/store/cbcxzibqf1ljyw5v902qyccqwr0r8515-curl-7.62.0/lib:/nix/store/rgs0rl2nr5icn0c46396drqdf9267dj3-gcc-7.3.0-lib/lib
searching for dependencies of /nix/store/lnwj0iwfd8qkykpxkl4q8ahs1dy6d3b1-powershell-6.1.1/share/powershell/System.Security.Cryptography.Native.OpenSsl.so
  libstdc++.so.6 -> found: /nix/store/rgs0rl2nr5icn0c46396drqdf9267dj3-gcc-7.3.0-lib/lib/libstdc++.so.6
setting RPATH to: /nix/store/rgs0rl2nr5icn0c46396drqdf9267dj3-gcc-7.3.0-lib/lib
searching for dependencies of /nix/store/lnwj0iwfd8qkykpxkl4q8ahs1dy6d3b1-powershell-6.1.1/share/powershell/libdbgshim.so
  libstdc++.so.6 -> found: /nix/store/rgs0rl2nr5icn0c46396drqdf9267dj3-gcc-7.3.0-lib/lib/libstdc++.so.6
setting RPATH to: /nix/store/rgs0rl2nr5icn0c46396drqdf9267dj3-gcc-7.3.0-lib/lib
/nix/store/lnwj0iwfd8qkykpxkl4q8ahs1dy6d3b1-powershell-6.1.1
```
