From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] racket: on darwin, use libiconv
Date: Sat, 24 Feb 2018 14:23:30 +0000
Message-ID: <35429.c368231676@nixpkgs.nixlore.dev>
In-Reply-To: <35429@nixpkgs.nixlore.dev>
References: <35429@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35429#issuecomment-368231676
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35429&attempt_id=906de8f2-4423-4a83-872a-71156ba4305d)

Partial log (click to expand)
```
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed

  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed

  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
  0 5315k    0 16073    0     0  61819      0  0:01:28 --:--:--  0:01:28 61582
  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
100 5315k  100 5315k    0     0  5435k      0 --:--:-- --:--:-- --:--:-- 5429k


  9 74.1M    9 7523k    0     0  5569k      0  0:00:13  0:00:01  0:00:12 5565k
 28 74.1M   28 20.9M    0     0  9330k      0  0:00:08  0:00:02  0:00:06 9326k
 45 74.1M   45 33.6M    0     0  10.1M      0  0:00:07  0:00:03  0:00:04 10.1M
 60 74.1M   60 45.1M    0     0  10.4M      0  0:00:07  0:00:04  0:00:03 10.4M
 76 74.1M   76 56.8M    0     0  10.6M      0  0:00:06  0:00:05  0:00:01 11.2M
 92 74.1M   92 68.3M    0     0  10.8M      0  0:00:06  0:00:06 --:--:-- 12.3M
100 74.1M  100 74.1M    0     0  10.8M      0  0:00:06  0:00:06 --:--:-- 11.7M

/nix/store/jvf7fjn1xv8aljyf2gj9671ik7c6dbgf-racket-6.12
/nix/store/0i492hfziqhlmgxcp5z0iyrmbpsbh97p-racket-minimal-6.12
```
