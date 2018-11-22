From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openiscsi: 2.0-873 -> 2.0-877
Date: Thu, 22 Nov 2018 11:48:58 +0000
Message-ID: <50873.c441006094@nixpkgs.nixlore.dev>
In-Reply-To: <50873@nixpkgs.nixlore.dev>
References: <50873@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50873#issuecomment-441006094
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unexpected error: command failed with exit code 1 on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50873&attempt_id=0a343efb-7122-4768-8c9c-129e09d33ae4)

Attempted: openiscsi

Partial log (click to expand)
```
trying https://github.com/open-iscsi/open-iscsi/archive/refs/tags/2.0-877.tar.gz
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100   140    0   140    0     0    595      0 --:--:-- --:--:-- --:--:--   595
  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
curl: (22) The requested URL returned error: 404 Not Found
error: cannot download source from any mirror
builder for '/nix/store/63c9f56j9di6nigl5kpmql90yscycjpx-source.drv' failed with exit code 1
cannot build derivation '/nix/store/k1kicj2dc70q1rw6qnnkf9vbcjiirvch-open-iscsi-2.0-877.drv': 1 dependencies couldn't be built
error: build of '/nix/store/k1kicj2dc70q1rw6qnnkf9vbcjiirvch-open-iscsi-2.0-877.drv' failed
```
