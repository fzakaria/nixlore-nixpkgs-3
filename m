From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] uhub: re-enable sqlite plugin / fix aarch64 build
Date: Thu, 11 Oct 2018 20:55:24 +0000
Message-ID: <48021.c429115323@nixpkgs.nixlore.dev>
In-Reply-To: <48021@nixpkgs.nixlore.dev>
References: <48021@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48021#issuecomment-429115323
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unexpected error: command failed with exit code 1 on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48021&attempt_id=a3e609bb-2f3f-4581-a6b4-e630cb1a32e3)

Attempted: uhub

Partial log (click to expand)
```
building '/nix/store/hi6r9xcxs597ch0f2kijr719xn11q3iv-47.patch.drv'...

trying https://github.com/janvidar/uhub/pull/47.patch
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100   138    0   138    0     0    958      0 --:--:-- --:--:-- --:--:--   951
100   735    0   735    0     0   1444      0 --:--:-- --:--:-- --:--:--  1444
fixed-output derivation produced path '/nix/store/c9gmgrvasy3c6fynsqdsx82q28b1a0vb-47.patch' with sha256 hash '07yik6za89ar5bxm7m2183i7f6hfbawbxvd4vs02n1zr2fgfxmiq' instead of the expected hash '0dwyas1b183dgyrp002im6qkxfhsfwscj25z7lrmawrq6xxxwxi4'
cannot build derivation '/nix/store/wcflny6d91adf8rybmad8a2h5vp5yp9w-uhub-0.5.0.drv': 1 dependencies couldn't be built
error: build of '/nix/store/wcflny6d91adf8rybmad8a2h5vp5yp9w-uhub-0.5.0.drv' failed
```
