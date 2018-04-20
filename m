From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] certbot: 0.22.2 -> 0.23.0
Date: Fri, 20 Apr 2018 15:00:29 +0000
Message-ID: <38744.c383124495@nixpkgs.nixlore.dev>
In-Reply-To: <38744@nixpkgs.nixlore.dev>
References: <38744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38744#issuecomment-383124495
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38744&attempt_id=c2f243a2-d751-4602-8b91-e0599992f34d)

Attempted: simp_le

Partial log (click to expand)
```
Processing ./simp_le_client-0.8.0-py2-none-any.whl
Requirement already satisfied: josepy in /nix/store/58gkr5y5hjnqb082gj9xvksqxv4iw01l-python2.7-josepy-1.0.1/lib/python2.7/site-packages (from simp-le-client==0.8.0)
Requirement already satisfied: pyOpenSSL in /nix/store/g2n1aq7lqsp3d5zcrbv23djbshjwp44l-python2.7-pyOpenSSL-17.5.0/lib/python2.7/site-packages (from simp-le-client==0.8.0)
Requirement already satisfied: pytz in /nix/store/dnwgg9xj48sra8gbdj2la74dhjgvf7rr-python2.7-pytz-2018.3/lib/python2.7/site-packages (from simp-le-client==0.8.0)
Requirement already satisfied: mock in /nix/store/w75df0zji8gsk55my73p6ynfzxqbfan2-python2.7-mock-2.0.0/lib/python2.7/site-packages (from simp-le-client==0.8.0)
Collecting acme<0.23,>=0.22 (from simp-le-client==0.8.0)
  Could not find a version that satisfies the requirement acme<0.23,>=0.22 (from simp-le-client==0.8.0) (from versions: )
No matching distribution found for acme<0.23,>=0.22 (from simp-le-client==0.8.0)
builder for '/nix/store/abp6vqxvxmrjsfg109sd52qqdm09agn7-simp_le-client-0.8.0.drv' failed with exit code 1
[31;1merror:[0m build of '/nix/store/abp6vqxvxmrjsfg109sd52qqdm09agn7-simp_le-client-0.8.0.drv' failed
```
