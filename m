From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] pythonPackages.cx_oracle: fix dlopen, patchelf and fix library path for oracle-instantclient binaries
Date: Thu, 17 May 2018 19:45:37 +0000
Message-ID: <40695.c389986624@nixpkgs.nixlore.dev>
In-Reply-To: <40695@nixpkgs.nixlore.dev>
References: <40695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40695#issuecomment-389986624
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40695&attempt_id=f6ad37dd-ec15-400f-b750-1dcc59b441b8)

Attempted: python

The following builds were skipped because they don't evaluate on x86_64-darwin: oracle-instantclient

Partial log (click to expand)
```


these paths will be fetched (8.81 MiB download, 49.77 MiB unpacked):
  /nix/store/hldbiyiqd85xs8i2vjxccd23aj5by0f7-python-2.7.14
  /nix/store/m1zibc42jw94g2n6askrdkha96mgwp2k-gdbm-1.14
  /nix/store/pkbcpy0r299xw5ibwa7ym6giab5ys021-openssl-1.0.2o
copying path '/nix/store/m1zibc42jw94g2n6askrdkha96mgwp2k-gdbm-1.14' from 'https://cache.nixos.org'...
copying path '/nix/store/pkbcpy0r299xw5ibwa7ym6giab5ys021-openssl-1.0.2o' from 'https://cache.nixos.org'...
copying path '/nix/store/hldbiyiqd85xs8i2vjxccd23aj5by0f7-python-2.7.14' from 'https://cache.nixos.org'...
/nix/store/hldbiyiqd85xs8i2vjxccd23aj5by0f7-python-2.7.14
```
