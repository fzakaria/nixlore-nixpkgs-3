From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] systemd: improve unit script drv naming
Date: Sat, 14 Jul 2018 17:26:23 +0000
Message-ID: <43534.c405037717@nixpkgs.nixlore.dev>
In-Reply-To: <43534@nixpkgs.nixlore.dev>
References: <43534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43534#issuecomment-405037717
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43534&attempt_id=187d2383-d8c0-42e5-91e0-62fa0628be5e)

Attempted: systemd

Partial log (click to expand)
```

  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
 65  363k   65  236k    0     0   236k      0  0:00:01 --:--:--  0:00:01 1702k
100  363k  100  363k    0     0   363k      0  0:00:01 --:--:--  0:00:01 2359k

fetching path ‘/nix/store/mhjpsx24jwm660rkcf43yrm2kww8q8y9-systemd-238’...

*** Downloading ‘https://nix-cache.s3.amazonaws.com/nar/1swd8lv1r5lr9j7w282pwzzzdb73s3a7w68x7ynrc7syb0pd6r9h.nar.xz’ (signed by ‘cache.nixos.org-1’) to ‘/nix/store/mhjpsx24jwm660rkcf43yrm2kww8q8y9-systemd-238’...
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed

  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
100 3894k  100 3894k    0     0  3894k      0  0:00:01 --:--:--  0:00:01 5752k

/nix/store/mhjpsx24jwm660rkcf43yrm2kww8q8y9-systemd-238
```
