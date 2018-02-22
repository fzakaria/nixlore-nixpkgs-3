From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cargo: unbreak aarch64 build
Date: Thu, 22 Feb 2018 11:53:49 +0000
Message-ID: <35331.c367657874@nixpkgs.nixlore.dev>
In-Reply-To: <35331@nixpkgs.nixlore.dev>
References: <35331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35331#issuecomment-367657874
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35331&attempt_id=a30c8905-c90c-455c-83fb-5904435fd094)

Partial log (click to expand)
```
these paths will be fetched (0.76 MiB download, 2.94 MiB unpacked):
  /nix/store/vv5ac2wmlv0s54xxng5vxd7p0kxyzfpm-fd-6.3.0
fetching path ‘/nix/store/vv5ac2wmlv0s54xxng5vxd7p0kxyzfpm-fd-6.3.0’...

*** Downloading ‘https://cache.nixos.org/nar/0cwgjzi6xmyz7my84r4dfaz62imxcgk04niac7bxfzzcy8q0xlpd.nar.xz’ (signed by ‘cache.nixos.org-1’) to ‘/nix/store/vv5ac2wmlv0s54xxng5vxd7p0kxyzfpm-fd-6.3.0’...
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed

  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
100  778k  100  778k    0     0  1646k      0 --:--:-- --:--:-- --:--:-- 1642k

/nix/store/vv5ac2wmlv0s54xxng5vxd7p0kxyzfpm-fd-6.3.0
```
