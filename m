From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opencv: flag to enable tbb
Date: Fri, 02 Mar 2018 12:10:29 +0000
Message-ID: <36170.c369904984@nixpkgs.nixlore.dev>
In-Reply-To: <36170@nixpkgs.nixlore.dev>
References: <36170@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36170#issuecomment-369904984
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36170&attempt_id=0801ca05-896d-4089-a6b7-3dd704c99b7e)

Partial log (click to expand)
```
these paths will be fetched (5.57 MiB download, 32.53 MiB unpacked):
  /nix/store/b3zv4ayy5nk9jmjhb6mx2gyn28z3hw0l-opencv-2.4.13
fetching path ‘/nix/store/b3zv4ayy5nk9jmjhb6mx2gyn28z3hw0l-opencv-2.4.13’...

*** Downloading ‘https://cache.nixos.org/nar/0zj9dw62j6hrhm7lr5frh67dn87r1pqr19h7iwl4kx0i79l5s4cv.nar.xz’ (signed by ‘cache.nixos.org-1’) to ‘/nix/store/b3zv4ayy5nk9jmjhb6mx2gyn28z3hw0l-opencv-2.4.13’...
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed

  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
 58 5703k   58 3320k    0     0  4398k      0  0:00:01 --:--:--  0:00:01 4392k
100 5703k  100 5703k    0     0  5766k      0 --:--:-- --:--:-- --:--:-- 5760k

/nix/store/b3zv4ayy5nk9jmjhb6mx2gyn28z3hw0l-opencv-2.4.13
```
