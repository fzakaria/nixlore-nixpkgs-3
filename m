From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coq: default to 8.7
Date: Wed, 07 Feb 2018 22:41:42 +0000
Message-ID: <34714.c363936211@nixpkgs.nixlore.dev>
In-Reply-To: <34714@nixpkgs.nixlore.dev>
References: <34714@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34714#issuecomment-363936211
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.gsc.io/?key=nixos/nixpkgs.34714&attempt_id=d227bcdc-fad0-4a03-8afd-c79b84c91867)

Partial log (click to expand)
```

  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
 54 2283k   54 1243k    0     0  1243k      0  0:00:01 --:--:--  0:00:01 3923k
100 2283k  100 2283k    0     0  2283k      0  0:00:01 --:--:--  0:00:01 5108k

fetching path ‘/nix/store/g4f8sh49shs96vzacaswpk37401s7qmr-coq-8.7.1’...

*** Downloading ‘https://nix-cache.s3.amazonaws.com/nar/0g6ivxjp9iy1giqjbvbiv5wpfmlviiz3gsbviz83z98ydm5iciph.nar.xz’ (signed by ‘cache.nixos.org-1’) to ‘/nix/store/g4f8sh49shs96vzacaswpk37401s7qmr-coq-8.7.1’...
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed

  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
 12 40.2M   12 5319k    0     0  5319k      0  0:00:07 --:--:--  0:00:07 7471k
 33 40.2M   33 13.3M    0     0  13.3M      0  0:00:03  0:00:01  0:00:02 7992k
 54 40.2M   54 21.7M    0     0  10.8M      0  0:00:03  0:00:02  0:00:01 8217k
 74 40.2M   74 30.1M    0     0  10.0M      0  0:00:04  0:00:03  0:00:01 8309k
 94 40.2M   94 37.9M    0     0  9727k      0  0:00:04  0:00:04 --:--:-- 8256k
100 40.2M  100 40.2M    0     0  10.0M      0  0:00:04  0:00:04 --:--:-- 8393k

/nix/store/g4f8sh49shs96vzacaswpk37401s7qmr-coq-8.7.1
```
