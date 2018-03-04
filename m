From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] imlib2: 1.4.10 -> 1.5.0
Date: Sun, 04 Mar 2018 14:41:44 +0000
Message-ID: <35460.c370234335@nixpkgs.nixlore.dev>
In-Reply-To: <35460@nixpkgs.nixlore.dev>
References: <35460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35460#issuecomment-370234335
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35460&attempt_id=8f79f7d0-8f6e-48f1-a706-ec549eb30519)

Partial log (click to expand)
```
builder for ‘/nix/store/75171fk1rjncsz3hwzmigiihjfn6h8vf-imlib2-1.5.0.tar.bz2.drv’ failed with exit code 1
fetching path ‘/nix/store/9qp7mb16s2g92p3ywz0i0srkpxdgs01i-libid3tag-0.15.1b-dev’...

*** Downloading ‘https://cache.nixos.org/nar/0b50bn5kyxmr9l6d1lxf8ba3j5d0yskqgkbilv4s4l77nzgvbz7g.nar.xz’ (signed by ‘cache.nixos.org-1’) to ‘/nix/store/9qp7mb16s2g92p3ywz0i0srkpxdgs01i-libid3tag-0.15.1b-dev’...
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed

  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
100  3252  100  3252    0     0   3252      0  0:00:01 --:--:--  0:00:01  4116

cannot build derivation ‘/nix/store/djdrl2jsh7sf8l3xmy5avah2syrjb3fw-imlib2-1.5.0.drv’: 1 dependencies couldn't be built
error: build of ‘/nix/store/djdrl2jsh7sf8l3xmy5avah2syrjb3fw-imlib2-1.5.0.drv’ failed
```
