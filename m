From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] pythonPackages.cx_oracle: fix dlopen, patchelf and fix library path for oracle-instantclient binaries
Date: Tue, 22 May 2018 00:21:47 +0000
Message-ID: <40695.c390824411@nixpkgs.nixlore.dev>
In-Reply-To: <40695@nixpkgs.nixlore.dev>
References: <40695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40695#issuecomment-390824411
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40695&attempt_id=ee0b8d1f-735a-41a5-b30d-546e4fc51136)

Attempted: python

Partial log (click to expand)
```
these paths will be fetched (7.82 MiB download, 46.35 MiB unpacked):
  /nix/store/hldbiyiqd85xs8i2vjxccd23aj5by0f7-python-2.7.14
  /nix/store/m1zibc42jw94g2n6askrdkha96mgwp2k-gdbm-1.14
copying path '/nix/store/m1zibc42jw94g2n6askrdkha96mgwp2k-gdbm-1.14' from 'https://cache.nixos.org'...
copying path '/nix/store/hldbiyiqd85xs8i2vjxccd23aj5by0f7-python-2.7.14' from 'https://cache.nixos.org'...
/nix/store/hldbiyiqd85xs8i2vjxccd23aj5by0f7-python-2.7.14
```
