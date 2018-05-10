From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] gnu-config: Update, allowing hacks to be removed
Date: Thu, 10 May 2018 20:51:21 +0000
Message-ID: <40040.c388181845@nixpkgs.nixlore.dev>
In-Reply-To: <40040@nixpkgs.nixlore.dev>
References: <40040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40040#issuecomment-388181845
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40040&attempt_id=13a06301-9a78-49a8-88c8-0066e74cb243)

Attempted: binutils, gnu-config

Partial log (click to expand)
```
trying http://git.savannah.gnu.org/cgit/config.git/plain/config.sub?id=b75cdc942a6172f63b34faf642b8c797239f6776
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
                                 Dload  Upload   Total   Spent    Left  Speed
100 36408  100 36408    0     0   195k      0 --:--:-- --:--:-- --:--:--  194k
100 44166  100 44166    0     0   209k      0 --:--:-- --:--:-- --:--:--  208k
building '/nix/store/nhxfkcplpq7k26z0k72f4c9v8djm6rs2-gnu-config-2016-12-31.drv'...
/nix/store/85000sjspshwiiz2mrzs7fin7n7ygc18-binutils-wrapper-2.30
/nix/store/s0y4m93amg876szdjknb273fr979xdxk-gnu-config-2016-12-31
```
