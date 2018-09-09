From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.CDDB: fix darwin build
Date: Sun, 09 Sep 2018 10:09:40 +0000
Message-ID: <46412.c419704483@nixpkgs.nixlore.dev>
In-Reply-To: <46412@nixpkgs.nixlore.dev>
References: <46412@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46412#issuecomment-419704483
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46412&attempt_id=24a9c616-4f98-4ac7-bbb7-78da3cd13d17)

Attempted: python27Packages.CDDB

Partial log (click to expand)
```
these paths will be fetched (0.82 MiB download, 1.00 MiB unpacked):
  /nix/store/na61qmyadmxkkhfyk7cyyib7f8cm8ys1-python2.7-CDDB-1.4
  /nix/store/w2cdqjbjcz7334a547pjxc0jwhq27nc4-python2.7-setuptools-40.2.0
copying path '/nix/store/w2cdqjbjcz7334a547pjxc0jwhq27nc4-python2.7-setuptools-40.2.0' from 'https://cache.nixos.org'...
copying path '/nix/store/na61qmyadmxkkhfyk7cyyib7f8cm8ys1-python2.7-CDDB-1.4' from 'https://cache.nixos.org'...
/nix/store/na61qmyadmxkkhfyk7cyyib7f8cm8ys1-python2.7-CDDB-1.4
```
