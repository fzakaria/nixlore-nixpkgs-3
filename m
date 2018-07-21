From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] powershell: 6.0.2 -> 6.0.3
Date: Sat, 21 Jul 2018 19:39:31 +0000
Message-ID: <43912.c406819091@nixpkgs.nixlore.dev>
In-Reply-To: <43912@nixpkgs.nixlore.dev>
References: <43912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43912#issuecomment-406819091
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43912&attempt_id=427fe77d-da9a-4453-820f-85f678d17e1f)

Attempted: powershell

Partial log (click to expand)
```
searching for dependencies of /nix/store/b653lpkf0lsx00xscr623i37zg3mb965-powershell-6.0.3/share/powershell/System.Security.Cryptography.Native.OpenSsl.so
  libstdc++.so.6 -> found: /nix/store/i5znwsdi9yybfydd1kbdrsq5s4phjm93-gcc-7.3.0-lib/lib/libstdc++.so.6
setting RPATH to: /nix/store/i5znwsdi9yybfydd1kbdrsq5s4phjm93-gcc-7.3.0-lib/lib
searching for dependencies of /nix/store/b653lpkf0lsx00xscr623i37zg3mb965-powershell-6.0.3/share/powershell/libdbgshim.so
  libunwind.so.8 -> found: /nix/store/0l0wh48q5kccg67wazpbq4mgrvs61r02-libunwind-1.2.1/lib/libunwind.so.8
  libuuid.so.1 -> found: /nix/store/sm6c44brmpkfbqiami630nn7ijwn5d13-util-linux-2.32/lib/libuuid.so.1
  libunwind-x86_64.so.8 -> found: /nix/store/0l0wh48q5kccg67wazpbq4mgrvs61r02-libunwind-1.2.1/lib/libunwind-x86_64.so.8
  libstdc++.so.6 -> found: /nix/store/i5znwsdi9yybfydd1kbdrsq5s4phjm93-gcc-7.3.0-lib/lib/libstdc++.so.6
setting RPATH to: /nix/store/0l0wh48q5kccg67wazpbq4mgrvs61r02-libunwind-1.2.1/lib:/nix/store/sm6c44brmpkfbqiami630nn7ijwn5d13-util-linux-2.32/lib:/nix/store/0l0wh48q5kccg67wazpbq4mgrvs61r02-libunwind-1.2.1/lib:/nix/store/i5znwsdi9yybfydd1kbdrsq5s4phjm93-gcc-7.3.0-lib/lib
/nix/store/b653lpkf0lsx00xscr623i37zg3mb965-powershell-6.0.3
```
