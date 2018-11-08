From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nginx: init ngx_aws_auth at 2.1.1
Date: Thu, 08 Nov 2018 19:24:17 +0000
Message-ID: <49933.c437124277@nixpkgs.nixlore.dev>
In-Reply-To: <49933@nixpkgs.nixlore.dev>
References: <49933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49933#issuecomment-437124277
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49933&attempt_id=8de4b521-9c4e-42a2-ab87-09e8c2f1ec24)

Attempted: nginx

Partial log (click to expand)
```
  /nix/store/4w2zbpv9ihl36kbpp6w5d1x33gp5ivfh-source
  /nix/store/c1d0qwva4ncx3473pl336q3fbjs5qslr-source
  /nix/store/d46g157wr0kyrjwij8wwal9qskxg1q2w-geoip-1.6.12
  /nix/store/jsqrk045m09i136mgcfjfai8i05nq14c-source
copying path '/nix/store/4w2zbpv9ihl36kbpp6w5d1x33gp5ivfh-source' from 'https://nix-cache.s3.amazonaws.com'...
copying path '/nix/store/d46g157wr0kyrjwij8wwal9qskxg1q2w-geoip-1.6.12' from 'https://nix-cache.s3.amazonaws.com'...
copying path '/nix/store/c1d0qwva4ncx3473pl336q3fbjs5qslr-source' from 'https://nix-cache.s3.amazonaws.com'...
copying path '/nix/store/jsqrk045m09i136mgcfjfai8i05nq14c-source' from 'https://nix-cache.s3.amazonaws.com'...
copying path '/nix/store/171w5p52assvclxsahfmq8i3gy2vqix8-nginx-1.14.0' from 'https://nix-cache.s3.amazonaws.com'...
/nix/store/171w5p52assvclxsahfmq8i3gy2vqix8-nginx-1.14.0
```
