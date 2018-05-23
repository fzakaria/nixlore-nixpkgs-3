From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libbsd: 0.8.7 -> 0.9.1
Date: Wed, 23 May 2018 06:50:42 +0000
Message-ID: <40969.c391239584@nixpkgs.nixlore.dev>
In-Reply-To: <40969@nixpkgs.nixlore.dev>
References: <40969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40969#issuecomment-391239584
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40969&attempt_id=fdb1c554-cfc8-448a-a70e-ccb040d178c5)

Attempted: libbsd

Partial log (click to expand)
```
patching file src/getentropy.c
patching file src/hash/sha512.h
patching file src/hash/sha512c.c
patching file src/nlist.c
patching file src/setproctitle.c
patching file src/strlcat.c
patching file src/strlcpy.c
patching file src/strmode.c
builder for '/nix/store/0k3sdkhk181px604s3gxm1h91g4gy8h7-libbsd-0.9.1.drv' failed with exit code 1
[31;1merror:[0m build of '/nix/store/0k3sdkhk181px604s3gxm1h91g4gy8h7-libbsd-0.9.1.drv' failed
```
