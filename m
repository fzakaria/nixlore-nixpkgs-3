From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mpv: fix darwin build
Date: Sun, 11 Mar 2018 08:29:55 +0000
Message-ID: <36699.c372098267@nixpkgs.nixlore.dev>
In-Reply-To: <36699@nixpkgs.nixlore.dev>
References: <36699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36699#issuecomment-372098267
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36699&attempt_id=c9fb68a6-69bc-47c8-aa95-a22f226d118b)

Partial log (click to expand)
```

  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
  7 1720k    7  135k    0     0   135k      0  0:00:12  0:00:01  0:00:11  134k
100 1720k  100 1720k    0     0  1720k      0  0:00:01  0:00:01 --:--:--  920k

fetching path ‘/nix/store/2yr38b81j9310hibd25w7zb00miqwkc3-mpv-0.27.0’...

*** Downloading ‘https://cache.nixos.org/nar/1v2n6j73v2302qawv8m2hfdbl7rji2fkfj3rk3vjc17r01cbkqx7.nar.xz’ (signed by ‘cache.nixos.org-1’) to ‘/nix/store/2yr38b81j9310hibd25w7zb00miqwkc3-mpv-0.27.0’...
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed

  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
 19  986k   19  196k    0     0   196k      0  0:00:05 --:--:--  0:00:05  211k
100  986k  100  986k    0     0   986k      0  0:00:01  0:00:01 --:--:--  616k

/nix/store/2yr38b81j9310hibd25w7zb00miqwkc3-mpv-0.27.0
```
