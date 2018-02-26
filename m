From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fceux: 2.2.2 -> 2.2.3
Date: Mon, 26 Feb 2018 07:12:53 +0000
Message-ID: <35641.c368409994@nixpkgs.nixlore.dev>
In-Reply-To: <35641@nixpkgs.nixlore.dev>
References: <35641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35641#issuecomment-368409994
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35641&attempt_id=85312c44-c26f-487a-9d9f-7a66fcda257d)

Partial log (click to expand)
```
g++ -o fceux-net-server -Wl,-rpath,/nix/store/bqjfwi16gpizbprlh4vcdpafs487gqp9-SDL-1.2.15/lib -Wl,--as-needed fceux-server/server.o fceux-server/md5.o fceux-server/throttle.o -L/nix/store/bqjfwi16gpizbprlh4vcdpafs487gqp9-SDL-1.2.15/lib -L/nix/store/hfnl6pk21bczw78syrc82piz2plzpw34-libX11-1.6.5/lib -lz -lSDL -lpthread -ldl -lX11
Install file: "fceux-net-server" as "/nix/store/dncd169c6vr8pi6zsaxvqykxw80w2253-fceux-2.2.3/bin/fceux-net-server"
Install file: "fceux.desktop" as "/nix/store/dncd169c6vr8pi6zsaxvqykxw80w2253-fceux-2.2.3/share/applications/fceux.desktop"
Install directory: "output" as "/nix/store/dncd169c6vr8pi6zsaxvqykxw80w2253-fceux-2.2.3/share/fceux"
Install file: "src/auxlib.lua" as "/nix/store/dncd169c6vr8pi6zsaxvqykxw80w2253-fceux-2.2.3/share/fceux/auxlib.lua"
Install file: "documentation/fceux-net-server.6" as "/nix/store/dncd169c6vr8pi6zsaxvqykxw80w2253-fceux-2.2.3/share/man/man6/fceux-net-server.6"
Install file: "documentation/fceux.6" as "/nix/store/dncd169c6vr8pi6zsaxvqykxw80w2253-fceux-2.2.3/share/man/man6/fceux.6"
Install file: "fceux.png" as "/nix/store/dncd169c6vr8pi6zsaxvqykxw80w2253-fceux-2.2.3/share/pixmaps/fceux.png"
scons: done building targets.
/nix/store/dncd169c6vr8pi6zsaxvqykxw80w2253-fceux-2.2.3
```
