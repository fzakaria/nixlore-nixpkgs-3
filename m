From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fceux: 2.2.2 -> 2.2.3
Date: Mon, 26 Feb 2018 09:40:17 +0000
Message-ID: <35641.c368442916@nixpkgs.nixlore.dev>
In-Reply-To: <35641@nixpkgs.nixlore.dev>
References: <35641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35641#issuecomment-368442916
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35641&attempt_id=d400410f-56ab-4331-b20f-a53d8baf918c)

Partial log (click to expand)
```
g++ -o fceux-net-server -Wl,-rpath,/nix/store/mqv18f5368cj4f4rs1cl2hlfpqavgj5f-SDL-1.2.15/lib -Wl,--as-needed fceux-server/server.o fceux-server/md5.o fceux-server/throttle.o -L/nix/store/mqv18f5368cj4f4rs1cl2hlfpqavgj5f-SDL-1.2.15/lib -L/nix/store/nhdz0xslz3p73k467lcakn8xspbg5kwv-libX11-1.6.5/lib -lz -lSDL -lpthread -ldl -lX11
Install file: "fceux-net-server" as "/nix/store/nygy2aqnr2cn1bxbbwnlflcy5ss3lnrm-fceux-2.2.3/bin/fceux-net-server"
Install file: "fceux.desktop" as "/nix/store/nygy2aqnr2cn1bxbbwnlflcy5ss3lnrm-fceux-2.2.3/share/applications/fceux.desktop"
Install directory: "output" as "/nix/store/nygy2aqnr2cn1bxbbwnlflcy5ss3lnrm-fceux-2.2.3/share/fceux"
Install file: "src/auxlib.lua" as "/nix/store/nygy2aqnr2cn1bxbbwnlflcy5ss3lnrm-fceux-2.2.3/share/fceux/auxlib.lua"
Install file: "documentation/fceux-net-server.6" as "/nix/store/nygy2aqnr2cn1bxbbwnlflcy5ss3lnrm-fceux-2.2.3/share/man/man6/fceux-net-server.6"
Install file: "documentation/fceux.6" as "/nix/store/nygy2aqnr2cn1bxbbwnlflcy5ss3lnrm-fceux-2.2.3/share/man/man6/fceux.6"
Install file: "fceux.png" as "/nix/store/nygy2aqnr2cn1bxbbwnlflcy5ss3lnrm-fceux-2.2.3/share/pixmaps/fceux.png"
scons: done building targets.
/nix/store/nygy2aqnr2cn1bxbbwnlflcy5ss3lnrm-fceux-2.2.3
```
