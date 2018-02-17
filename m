From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aws-sdk-cpp: fix on darwin
Date: Sat, 17 Feb 2018 16:10:47 +0000
Message-ID: <31650.c366451323@nixpkgs.nixlore.dev>
In-Reply-To: <31650@nixpkgs.nixlore.dev>
References: <31650@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31650#issuecomment-366451323
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.31650&attempt_id=0e1cc5f5-dffb-44e8-b849-b89c38bc1ea9)

Partial log (click to expand)
```

  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
100  220k  100  220k    0     0   525k      0 --:--:-- --:--:-- --:--:--  525k

fetching path ‘/nix/store/mzfjiwjw21sd33j7456bdyci3zhs167w-aws-sdk-cpp-1.3.22’...

*** Downloading ‘https://cache.nixos.org/nar/1djac7lrqr6fxdxnagq9flyd04fj94yhkvyl43n61vsa2fvgnp1g.nar.xz’ (signed by ‘cache.nixos.org-1’) to ‘/nix/store/mzfjiwjw21sd33j7456bdyci3zhs167w-aws-sdk-cpp-1.3.22’...
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed

  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
  1 17.1M    1  219k    0     0   490k      0  0:00:35 --:--:--  0:00:35  489k
 62 17.1M   62 10.6M    0     0  7117k      0  0:00:02  0:00:01  0:00:01 7112k
100 17.1M  100 17.1M    0     0  8020k      0  0:00:02  0:00:02 --:--:-- 8020k

/nix/store/mzfjiwjw21sd33j7456bdyci3zhs167w-aws-sdk-cpp-1.3.22
```
