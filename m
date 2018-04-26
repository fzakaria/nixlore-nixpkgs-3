From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] accountsservice: 0.6.46 -> 0.6.47
Date: Thu, 26 Apr 2018 15:19:38 +0000
Message-ID: <39559.c384680413@nixpkgs.nixlore.dev>
In-Reply-To: <39559@nixpkgs.nixlore.dev>
References: <39559@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39559#issuecomment-384680413
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39559&attempt_id=524c3401-cf8a-4604-a53f-ab30ce7fd465)

Attempted: accountsservice

Partial log (click to expand)
```
Removing /nix/store/laksps0wkwn68ziqvclk7j3vbc7wlhb9-accountsservice-0.6.47/share/gtk-doc
rmdir: failed to remove '/nix/store/laksps0wkwn68ziqvclk7j3vbc7wlhb9-accountsservice-0.6.47/share': Directory not empty
shrinking RPATHs of ELF executables and libraries in /nix/store/laksps0wkwn68ziqvclk7j3vbc7wlhb9-accountsservice-0.6.47
shrinking /nix/store/laksps0wkwn68ziqvclk7j3vbc7wlhb9-accountsservice-0.6.47/lib/libaccountsservice.so.0.0.0
shrinking /nix/store/laksps0wkwn68ziqvclk7j3vbc7wlhb9-accountsservice-0.6.47/libexec/.accounts-daemon-wrapped
strip is /nix/store/j7d4mr0ikv974ig7yzhknpsq288js4bs-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/laksps0wkwn68ziqvclk7j3vbc7wlhb9-accountsservice-0.6.47/lib  /nix/store/laksps0wkwn68ziqvclk7j3vbc7wlhb9-accountsservice-0.6.47/libexec
patching script interpreter paths in /nix/store/laksps0wkwn68ziqvclk7j3vbc7wlhb9-accountsservice-0.6.47
checking for references to /build in /nix/store/laksps0wkwn68ziqvclk7j3vbc7wlhb9-accountsservice-0.6.47...
/nix/store/laksps0wkwn68ziqvclk7j3vbc7wlhb9-accountsservice-0.6.47
```
