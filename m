From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] calibre: 3.17.0 -> 3.19.0
Date: Tue, 13 Mar 2018 11:06:23 +0000
Message-ID: <36905.c372628515@nixpkgs.nixlore.dev>
In-Reply-To: <36905@nixpkgs.nixlore.dev>
References: <36905@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36905#issuecomment-372628515
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36905&attempt_id=7318f81a-cfb1-4d32-b8f0-36829f468a4c)

Attempted: calibre

Partial log (click to expand)
```

building path(s) ‘/nix/store/p95jwmf7r7h1y971mqab32dk8wlncgq9-calibre-3.19.0.tar.xz’

trying https://download.calibre-ebook.com/3.19.0/calibre-3.19.0.tar.xz
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed

  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
  0 36.4M    0  239k    0     0   480k      0  0:01:17 --:--:--  0:01:17  479k
 33 36.4M   33 12.1M    0     0  8412k      0  0:00:04  0:00:01  0:00:03 8406k
 71 36.4M   71 25.9M    0     0  10.4M      0  0:00:03  0:00:02  0:00:01 10.4M
100 36.4M  100 36.4M    0     0  11.6M      0  0:00:03  0:00:03 --:--:-- 11.6M
output path ‘/nix/store/p95jwmf7r7h1y971mqab32dk8wlncgq9-calibre-3.19.0.tar.xz’ has sha256 hash ‘0sann0aw6ngvmqp7049zg6hyqjrb5myq5ivr4r9x732c1cnjhhw9’ when ‘1w6hw1s0d4daa4q2ykzhxdndiq61l8z7ls7rxh7k7p62ia0i5sxp’ was expected
cannot build derivation ‘/nix/store/pi6i5k3b47f3hxxhnnhw2i93fwmlg8bi-calibre-3.19.0.drv’: 1 dependencies couldn't be built
error: build of ‘/nix/store/pi6i5k3b47f3hxxhnnhw2i93fwmlg8bi-calibre-3.19.0.drv’ failed
```
