From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] apktool: 2.3.3 -> 2.3.4
Date: Tue, 25 Sep 2018 15:27:13 +0000
Message-ID: <47337.c424389771@nixpkgs.nixlore.dev>
In-Reply-To: <47337@nixpkgs.nixlore.dev>
References: <47337@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47337#issuecomment-424389771
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unexpected error: command failed with exit code 1 on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47337&attempt_id=879731dc-cf57-4f19-8e21-dc38e6e36218)

Attempted: apktool

Partial log (click to expand)
```
copying path '/nix/store/vzyjiy4af41wmsnz5b51a5yfmmbq4kp5-android-build-tools-r26.0.2' from 'https://cache.nixos.org'...
building '/nix/store/2ghsvqchqnsnh7bxfnz0sqgqri17s25i-apktool_2.3.4.jar.drv'...
/nix/store/qjk2h301faawvbnhv5azhyiaw6vrqalg-builder.sh: fork: retry: Resource temporarily unavailable
/nix/store/qjk2h301faawvbnhv5azhyiaw6vrqalg-builder.sh: fork: retry: Resource temporarily unavailable
/nix/store/qjk2h301faawvbnhv5azhyiaw6vrqalg-builder.sh: fork: retry: Resource temporarily unavailable
/nix/store/qjk2h301faawvbnhv5azhyiaw6vrqalg-builder.sh: fork: retry: Resource temporarily unavailable
/nix/store/qjk2h301faawvbnhv5azhyiaw6vrqalg-builder.sh: fork: Resource temporarily unavailable
builder for '/nix/store/2ghsvqchqnsnh7bxfnz0sqgqri17s25i-apktool_2.3.4.jar.drv' failed with exit code 254
cannot build derivation '/nix/store/hrk5wp19bl1q2497nz1l9fk8am159ss1-apktool-2.3.4.drv': 1 dependencies couldn't be built
error: build of '/nix/store/hrk5wp19bl1q2497nz1l9fk8am159ss1-apktool-2.3.4.drv' failed
```
