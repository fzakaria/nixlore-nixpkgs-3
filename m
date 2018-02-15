From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Fix build of acl and attr from source with unstable Nix
Date: Thu, 15 Feb 2018 20:28:29 +0000
Message-ID: <35016.c366051542@nixpkgs.nixlore.dev>
In-Reply-To: <35016@nixpkgs.nixlore.dev>
References: <35016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35016#issuecomment-366051542
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35016&attempt_id=b6dbc131-a554-489e-b385-69e8efa6c92c)

Partial log (click to expand)
```

fetching path ‘/nix/store/ps74z1b38zyqy9abqwqgp3w8cybxa7la-acl-2.2.52-bin’...

*** Downloading ‘https://nix-cache.s3.amazonaws.com/nar/0csvj8jf60psazqgz9sfkz1d19npq20mzkh85g26nsxl2xm8bbmi.nar.xz’ (signed by ‘cache.nixos.org-1’) to ‘/nix/store/ps74z1b38zyqy9abqwqgp3w8cybxa7la-acl-2.2.52-bin’...
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed

  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
100 23296  100 23296    0     0  23296      0  0:00:01 --:--:--  0:00:01  669k

/nix/store/ps74z1b38zyqy9abqwqgp3w8cybxa7la-acl-2.2.52-bin
/nix/store/6a5r284x0ljcnjfslx1vcnawh19jzxxi-attr-2.4.47-bin
```
