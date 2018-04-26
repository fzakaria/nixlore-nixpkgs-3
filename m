From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sacrifice: fix runtime on darwin
Date: Thu, 26 Apr 2018 18:21:04 +0000
Message-ID: <39503.c384740967@nixpkgs.nixlore.dev>
In-Reply-To: <39503@nixpkgs.nixlore.dev>
References: <39503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39503#issuecomment-384740967
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39503&attempt_id=e6f6ba53-bb4b-4941-bbce-f2da667bba2c)

Attempted: sacrifice

Partial log (click to expand)
```
these paths will be fetched (15.85 MiB download, 70.50 MiB unpacked):
  /nix/store/5y0lwlkpq1a5bxz512ll2hj1cbwm1vxh-sacrifice-1.0.0
  /nix/store/bimnyrrwbcj8552ayg7g704mmdxpkc1d-pythia-8.226
copying path '/nix/store/bimnyrrwbcj8552ayg7g704mmdxpkc1d-pythia-8.226' from 'https://cache.nixos.org'...
copying path '/nix/store/5y0lwlkpq1a5bxz512ll2hj1cbwm1vxh-sacrifice-1.0.0' from 'https://cache.nixos.org'...
/nix/store/5y0lwlkpq1a5bxz512ll2hj1cbwm1vxh-sacrifice-1.0.0
```
