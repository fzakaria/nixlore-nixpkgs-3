From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] seafile-client: 6.1.8 -> 6.2.1
Date: Fri, 06 Jul 2018 09:12:02 +0000
Message-ID: <43106.c402976826@nixpkgs.nixlore.dev>
In-Reply-To: <43106@nixpkgs.nixlore.dev>
References: <43106@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43106#issuecomment-402976826
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43106&attempt_id=1b606dbc-e892-467d-8ee1-6d5e0e91e88f)

Attempted: libsearpc, seafile-client, seafile-shared

Partial log (click to expand)
```
shrinking /nix/store/npgr2m022zi6qm3b1v1bw93cgmwlpk1y-ccnet-6.1.8/bin/ccnet-init
shrinking /nix/store/npgr2m022zi6qm3b1v1bw93cgmwlpk1y-ccnet-6.1.8/bin/ccnet
shrinking /nix/store/npgr2m022zi6qm3b1v1bw93cgmwlpk1y-ccnet-6.1.8/lib/libccnet.so.0.0.0
strip is /nix/store/4qvrxzxa535y8304mk195x50b6p9607d-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/npgr2m022zi6qm3b1v1bw93cgmwlpk1y-ccnet-6.1.8/lib  /nix/store/npgr2m022zi6qm3b1v1bw93cgmwlpk1y-ccnet-6.1.8/bin
patching script interpreter paths in /nix/store/npgr2m022zi6qm3b1v1bw93cgmwlpk1y-ccnet-6.1.8
checking for references to /build in /nix/store/npgr2m022zi6qm3b1v1bw93cgmwlpk1y-ccnet-6.1.8...
cannot build derivation '/nix/store/lil8xxb2ak4s5j4dgx7nkmp2y11ch4zv-seafile-shared-6.2.1.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/6x49jlyxi80ckryr0wsdsw9n2cd5zab8-seafile-client-6.2.1.drv': 1 dependencies couldn't be built
error: build of '/nix/store/6x49jlyxi80ckryr0wsdsw9n2cd5zab8-seafile-client-6.2.1.drv', '/nix/store/lil8xxb2ak4s5j4dgx7nkmp2y11ch4zv-seafile-shared-6.2.1.drv' failed
```
