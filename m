From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lua51Packages.luarocks: 2.4.3 -> 2.4.4
Date: Wed, 21 Mar 2018 01:26:44 +0000
Message-ID: <37505.c374810839@nixpkgs.nixlore.dev>
In-Reply-To: <37505@nixpkgs.nixlore.dev>
References: <37505@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37505#issuecomment-374810839
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37505&attempt_id=3a081f56-ad4b-4381-906e-24c4b6baac6b)

Attempted: lua51Packages.luarocks

Partial log (click to expand)
```
   echo '   { name = [[system]], root = [[/nix/store/az3lanws83s5q26z1s03rx6z6yxphjbq-luarocks-2.4.4]] }' >> "/nix/store/az3lanws83s5q26z1s03rx6z6yxphjbq-luarocks-2.4.4/etc/luarocks/config-5.1.lua" ;\
   echo '}' >> "/nix/store/az3lanws83s5q26z1s03rx6z6yxphjbq-luarocks-2.4.4/etc/luarocks/config-5.1.lua" ;\
fi
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/az3lanws83s5q26z1s03rx6z6yxphjbq-luarocks-2.4.4
strip is /nix/store/fzcs0fn6bb04m82frhlb78nc03ny3w55-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/az3lanws83s5q26z1s03rx6z6yxphjbq-luarocks-2.4.4/bin
patching script interpreter paths in /nix/store/az3lanws83s5q26z1s03rx6z6yxphjbq-luarocks-2.4.4
checking for references to /build in /nix/store/az3lanws83s5q26z1s03rx6z6yxphjbq-luarocks-2.4.4...
/nix/store/az3lanws83s5q26z1s03rx6z6yxphjbq-luarocks-2.4.4
```
