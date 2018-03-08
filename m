From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] virtualbox: drop headless patch that no longer applies, fixed upstream
Date: Thu, 08 Mar 2018 00:42:01 +0000
Message-ID: <36466.c371337359@nixpkgs.nixlore.dev>
In-Reply-To: <36466@nixpkgs.nixlore.dev>
References: <36466@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36466#issuecomment-371337359
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36466&attempt_id=9f272f25-6aac-4f02-8297-d7795225d1cc)

Partial log (click to expand)
```

  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
  0 1909k    0 17036    0     0  17036      0  0:01:54 --:--:--  0:01:54 28019
 49 1909k   49  947k    0     0   947k      0  0:00:02  0:00:01  0:00:01  607k
100 1909k  100 1909k    0     0  1909k      0  0:00:01  0:00:01 --:--:--  977k

fetching path ‘/nix/store/wnj6bl0771gjy74nfr8ckmj01xczk825-virtualbox-5.2.6’...

*** Downloading ‘https://cache.nixos.org/nar/1czj2j41qz9sx35c10c9nws3qm93jlpcinpikk093xfs9p64ai5y.nar.xz’ (signed by ‘cache.nixos.org-1’) to ‘/nix/store/wnj6bl0771gjy74nfr8ckmj01xczk825-virtualbox-5.2.6’...
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed

  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
  0 22.1M    0 34443    0     0  34443      0  0:11:14 --:--:--  0:11:14 73127
  4 22.1M    4 1054k    0     0  1054k      0  0:00:21  0:00:01  0:00:20  726k
 23 22.1M   23 5235k    0     0  2617k      0  0:00:08  0:00:02  0:00:06 2135k
 69 22.1M   69 15.4M    0     0  5262k      0  0:00:04  0:00:03  0:00:01 4511k
100 22.1M  100 22.1M    0     0  7560k      0  0:00:03  0:00:03 --:--:-- 5683k

/nix/store/wnj6bl0771gjy74nfr8ckmj01xczk825-virtualbox-5.2.6
```
