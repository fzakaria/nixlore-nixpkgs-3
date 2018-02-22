From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gcc7: fix native and cross-musl build, sync w/gcc6 fixes
Date: Thu, 22 Feb 2018 03:37:52 +0000
Message-ID: <35310.c367557463@nixpkgs.nixlore.dev>
In-Reply-To: <35310@nixpkgs.nixlore.dev>
References: <35310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35310#issuecomment-367557463
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35310&attempt_id=316e6c88-5e01-4a89-a89c-c6cf1fcc3357)

Partial log (click to expand)
```

  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
 34 30.6M   34 10.5M    0     0  8660k      0  0:00:03  0:00:01  0:00:02 8653k
 76 30.6M   76 23.4M    0     0  10.5M      0  0:00:02  0:00:02 --:--:-- 10.5M
100 30.6M  100 30.6M    0     0  10.9M      0  0:00:02  0:00:02 --:--:-- 10.9M

fetching path ‘/nix/store/7ygz301k24r5jaii99rmi7rinjkwbplj-gcc-wrapper-7.3.0’...

*** Downloading ‘https://cache.nixos.org/nar/16xl9sbgylvgrb6l77zh9jc9lvqvhah8v5yywkdrwifknky873a5.nar.xz’ (signed by ‘cache.nixos.org-1’) to ‘/nix/store/7ygz301k24r5jaii99rmi7rinjkwbplj-gcc-wrapper-7.3.0’...
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed

  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
100  6824  100  6824    0     0  27627      0 --:--:-- --:--:-- --:--:-- 27627

/nix/store/7ygz301k24r5jaii99rmi7rinjkwbplj-gcc-wrapper-7.3.0
```
