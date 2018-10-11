From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] uhub: re-enable sqlite plugin / fix aarch64 build
Date: Thu, 11 Oct 2018 20:56:03 +0000
Message-ID: <48021.c429115522@nixpkgs.nixlore.dev>
In-Reply-To: <48021@nixpkgs.nixlore.dev>
References: <48021@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48021#issuecomment-429115522
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unexpected error: command failed with exit code 1 on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48021&attempt_id=b0b17c5a-1979-426a-bcab-a2ee9e1bf2f4)

Attempted: uhub

Partial log (click to expand)
```
building '/nix/store/m307n826lg8k6366dcw8c1xy3hnjpwl3-47.patch.drv'...

trying https://github.com/janvidar/uhub/pull/47.patch
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100   138    0   138    0     0   1301      0 --:--:-- --:--:-- --:--:--  1314
100   735    0   735    0     0   2161      0 --:--:-- --:--:-- --:--:--  2161
fixed-output derivation produced path '/nix/store/c9gmgrvasy3c6fynsqdsx82q28b1a0vb-47.patch' with sha256 hash '07yik6za89ar5bxm7m2183i7f6hfbawbxvd4vs02n1zr2fgfxmiq' instead of the expected hash '0dwyas1b183dgyrp002im6qkxfhsfwscj25z7lrmawrq6xxxwxi4'
cannot build derivation '/nix/store/hclc7syc7hfjygxl4hxyiw15295jj6y3-uhub-0.5.0.drv': 1 dependencies couldn't be built
error: build of '/nix/store/hclc7syc7hfjygxl4hxyiw15295jj6y3-uhub-0.5.0.drv' failed
```
