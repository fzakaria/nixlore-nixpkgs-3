From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] php: 7.1.14 -> 7.2.2
Date: Wed, 07 Feb 2018 22:44:21 +0000
Message-ID: <34705.c363936864@nixpkgs.nixlore.dev>
In-Reply-To: <34705@nixpkgs.nixlore.dev>
References: <34705@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34705#issuecomment-363936864
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.gsc.io/?key=nixos/nixpkgs.34705&attempt_id=36ebb4f3-2d6e-4208-b1d2-9e8594fc4685)

Partial log (click to expand)
```
  /nix/store/4fc0811f5ljvjcrll63mphcsj5y95ban-php-7.2.2
fetching path ‘/nix/store/4fc0811f5ljvjcrll63mphcsj5y95ban-php-7.2.2’...
could not download ‘http://192.168.0.203:32062/4fc0811f5ljvjcrll63mphcsj5y95ban.narinfo’ (Curl error 7)

*** Downloading ‘http://cache.nixos.org/nar/1z2423bhnxrk70xs064c4jjbkkba1j0qizbdhjq84bjl8hc7wqps.nar.xz’ (signed by ‘cache.nixos.org-1’) to ‘/nix/store/4fc0811f5ljvjcrll63mphcsj5y95ban-php-7.2.2’...
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed

  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
  2 18.4M    2  426k    0     0   426k      0  0:00:44 --:--:--  0:00:44  470k
 14 18.4M   14 2660k    0     0  2660k      0  0:00:07  0:00:01  0:00:06 1414k
 37 18.4M   37 7003k    0     0  3501k      0  0:00:05  0:00:02  0:00:03 2424k
 47 18.4M   47 9069k    0     0  3023k      0  0:00:06  0:00:03  0:00:03 2341k
 52 18.4M   52 9925k    0     0  2481k      0  0:00:07  0:00:04  0:00:03 2037k
 62 18.4M   62 11.4M    0     0  2344k      0  0:00:08  0:00:05  0:00:03 2274k
 77 18.4M   77 14.3M    0     0  2454k      0  0:00:07  0:00:06  0:00:01 2417k
100 18.4M  100 18.4M    0     0  2699k      0  0:00:07  0:00:07 --:--:-- 2392k

/nix/store/4fc0811f5ljvjcrll63mphcsj5y95ban-php-7.2.2
```
