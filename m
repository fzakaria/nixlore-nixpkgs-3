From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pam_mount: do not re-prompt for password
Date: Thu, 08 Nov 2018 08:16:01 +0000
Message-ID: <49896.c436909352@nixpkgs.nixlore.dev>
In-Reply-To: <49896@nixpkgs.nixlore.dev>
References: <49896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49896#issuecomment-436909352
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49896&attempt_id=cd05dd87-0d21-4214-aaf6-a2634d422818)

Attempted: pam_mount

Partial log (click to expand)
```
  /nix/store/4v5nkv8hkilimfxvmwkfl0mlry3qqzk9-popt-1.16
  /nix/store/cnf1jgv1x1d7wry1iihq3hfpmkw7m6kd-cryptsetup-2.0.4
  /nix/store/k82pz2skh0nkka51q1mbd5yz6nzy2fxd-pam_mount-2.16
  /nix/store/y2j8pmv853n1a67bll402gnrg9j6hbby-json-c-0.13.1
copying path '/nix/store/y2j8pmv853n1a67bll402gnrg9j6hbby-json-c-0.13.1' from 'https://nix-cache.s3.amazonaws.com'...
copying path '/nix/store/27lqfbkwss1z2wqqvfv1nqbfypcarsr5-libHX-3.22' from 'https://nix-cache.s3.amazonaws.com'...
copying path '/nix/store/4v5nkv8hkilimfxvmwkfl0mlry3qqzk9-popt-1.16' from 'https://nix-cache.s3.amazonaws.com'...
copying path '/nix/store/cnf1jgv1x1d7wry1iihq3hfpmkw7m6kd-cryptsetup-2.0.4' from 'https://nix-cache.s3.amazonaws.com'...
copying path '/nix/store/k82pz2skh0nkka51q1mbd5yz6nzy2fxd-pam_mount-2.16' from 'https://nix-cache.s3.amazonaws.com'...
/nix/store/k82pz2skh0nkka51q1mbd5yz6nzy2fxd-pam_mount-2.16
```
