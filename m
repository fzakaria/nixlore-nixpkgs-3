From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] minecraft-launcher: fix broken url
Date: Sun, 01 Mar 2020 21:14:58 +0000
Message-ID: <81450.c593146520@nixpkgs.nixlore.dev>
In-Reply-To: <81450@nixpkgs.nixlore.dev>
References: <81450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81450#issuecomment-593146520
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The link works for me:
```
nix-build -A minecraft.src --check
checking outputs of '/nix/store/cxb0ms2b7f1zgncd5hzz3cr4q5g75vx5-minecraft-launcher_2.1.11314.tar.gz.drv'...

trying https://launcher.mojang.com/download/linux/x86_64/minecraft-launcher_2.1.11314.tar.gz
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100 70.2M  100 70.2M    0     0  4507k      0  0:00:15  0:00:15 --:--:-- 5353k
/nix/store/83csm2m15w4bncrw0g2ziakgcdby86mp-minecraft-launcher_2.1.11314.tar.gz
```
