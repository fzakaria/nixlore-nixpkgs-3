From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] influxdb: supports darwin
Date: Fri, 22 Jun 2018 06:08:45 +0000
Message-ID: <42360.c399330804@nixpkgs.nixlore.dev>
In-Reply-To: <42360@nixpkgs.nixlore.dev>
References: <42360@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42360#issuecomment-399330804
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42360&attempt_id=156d1441-c68f-4951-9870-477caff8fe65)

Attempted: influxdb

Partial log (click to expand)
```
these paths will be fetched (16.01 MiB download, 76.58 MiB unpacked):
  /nix/store/807g8vfvyfwhvqfr0gfb526v2w2xm18b-iana-etc-20180405
  /nix/store/d5djbvna6ffvviqnkpy29p0798zprchr-glibc-2.27
  /nix/store/gx1l5rvgl7sr3y88w8snqhpps1f7plj4-influxdb-1.4.1-bin
  /nix/store/ydbbcl0pa7glra0pb23qg4zxsiv95m3p-tzdata-2018e
copying path '/nix/store/d5djbvna6ffvviqnkpy29p0798zprchr-glibc-2.27' from 'https://cache.nixos.org'...
copying path '/nix/store/807g8vfvyfwhvqfr0gfb526v2w2xm18b-iana-etc-20180405' from 'https://cache.nixos.org'...
copying path '/nix/store/ydbbcl0pa7glra0pb23qg4zxsiv95m3p-tzdata-2018e' from 'https://cache.nixos.org'...
copying path '/nix/store/gx1l5rvgl7sr3y88w8snqhpps1f7plj4-influxdb-1.4.1-bin' from 'https://cache.nixos.org'...
/nix/store/gx1l5rvgl7sr3y88w8snqhpps1f7plj4-influxdb-1.4.1-bin
```
