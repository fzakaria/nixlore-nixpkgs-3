From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] certbot: 0.22.2 -> 0.23.0
Date: Fri, 20 Apr 2018 15:01:39 +0000
Message-ID: <38744.c383124844@nixpkgs.nixlore.dev>
In-Reply-To: <38744@nixpkgs.nixlore.dev>
References: <38744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38744#issuecomment-383124844
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38744&attempt_id=2abc3960-5c68-425c-a9cd-9ca5fa85a074)

Attempted: simp_le

Partial log (click to expand)
```
adding 'simp_le_client-0.8.0.dist-info/RECORD'
installing
/build/simp_le-client-0.8.0/dist /build/simp_le-client-0.8.0
Processing ./simp_le_client-0.8.0-py2-none-any.whl
Requirement already satisfied: pyOpenSSL in /nix/store/5invawxwgbj37k6868xansjsvxcisc4c-python2.7-pyOpenSSL-17.5.0/lib/python2.7/site-packages (from simp-le-client==0.8.0)
Collecting acme<0.23,>=0.22 (from simp-le-client==0.8.0)
  Could not find a version that satisfies the requirement acme<0.23,>=0.22 (from simp-le-client==0.8.0) (from versions: )
No matching distribution found for acme<0.23,>=0.22 (from simp-le-client==0.8.0)
builder for '/nix/store/9ln06y6ys1pq88nxd3ia39c2n7qwa6yi-simp_le-client-0.8.0.drv' failed with exit code 1
[31;1merror:[0m build of '/nix/store/9ln06y6ys1pq88nxd3ia39c2n7qwa6yi-simp_le-client-0.8.0.drv' failed
```
