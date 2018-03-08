From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] SDL: propagate X11 libs even when building statically against them on Darwin
Date: Thu, 08 Mar 2018 15:28:54 +0000
Message-ID: <36514.c371521531@nixpkgs.nixlore.dev>
In-Reply-To: <36514@nixpkgs.nixlore.dev>
References: <36514@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36514#issuecomment-371521531
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36514&attempt_id=ec07ec9c-2e06-4970-b35d-5284b14c74bd)

Partial log (click to expand)
```

*** Downloading ‘https://cache.nixos.org/nar/0p553r92nvcq8izdwna3cxhshv15qyf8kpw9cvd00dr7c2jpgqkx.nar.xz’ (signed by ‘cache.nixos.org-1’) to ‘/nix/store/4rg74yd7vm9jij2akz1wp7xcwxm3vajb-SDL_mixer-1.2.12’...
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed

  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
100 70768  100 70768    0     0   330k      0 --:--:-- --:--:-- --:--:--  329k

/nix/store/p26kggyw4s40cn0180i3519d7pfzlsrw-SDL-1.2.15
/nix/store/ryhabjvmpqnbyymsd9qs4957vam29dxv-SDL_image-1.2.12
/nix/store/rfy7vqvfpy6rcsgr5ah0f3kjnrrs5i5r-SDL_ttf-2.0.11
/nix/store/4rg74yd7vm9jij2akz1wp7xcwxm3vajb-SDL_mixer-1.2.12
```
