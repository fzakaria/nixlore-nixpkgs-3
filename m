From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lua51Packages.luarocks: 2.4.3 -> 2.4.4
Date: Wed, 21 Mar 2018 00:03:27 +0000
Message-ID: <37505.c374798381@nixpkgs.nixlore.dev>
In-Reply-To: <37505@nixpkgs.nixlore.dev>
References: <37505@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37505#issuecomment-374798381
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37505&attempt_id=51af909c-7765-427a-9239-680abffa6207)

Attempted: lua51Packages.luarocks

Partial log (click to expand)
```
      echo '   { name = [[user]], root = home..[[/.luarocks]] },' >> "/nix/store/d237v1yqmp4sx2j5jcgl7lz7mp0ff08c-luarocks-2.4.4/etc/luarocks/config-5.1.lua" ;\
   fi ;\
   echo '   { name = [[system]], root = [[/nix/store/d237v1yqmp4sx2j5jcgl7lz7mp0ff08c-luarocks-2.4.4]] }' >> "/nix/store/d237v1yqmp4sx2j5jcgl7lz7mp0ff08c-luarocks-2.4.4/etc/luarocks/config-5.1.lua" ;\
   echo '}' >> "/nix/store/d237v1yqmp4sx2j5jcgl7lz7mp0ff08c-luarocks-2.4.4/etc/luarocks/config-5.1.lua" ;\
fi
post-installation fixup
strip is /nix/store/vb6mgjqgd9h11nbv60fvrp1ls9nxck2y-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/d237v1yqmp4sx2j5jcgl7lz7mp0ff08c-luarocks-2.4.4/bin
patching script interpreter paths in /nix/store/d237v1yqmp4sx2j5jcgl7lz7mp0ff08c-luarocks-2.4.4
/nix/store/d237v1yqmp4sx2j5jcgl7lz7mp0ff08c-luarocks-2.4.4
```
