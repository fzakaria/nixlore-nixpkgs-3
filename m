From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.libnacl: fix build on darwin
Date: Sun, 16 Sep 2018 08:22:18 +0000
Message-ID: <46731.c421722368@nixpkgs.nixlore.dev>
In-Reply-To: <46731@nixpkgs.nixlore.dev>
References: <46731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46731#issuecomment-421722368
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46731&attempt_id=20f98139-51e6-49d8-ad14-e9da65edbe23)

Attempted: python36Packages.libnacl, python27Packages.libnacl

Partial log (click to expand)
```
  /nix/store/sb88r9crdhinhkm6vpxwzf5zmij86p8v-python3-3.6.6
  /nix/store/w2cdqjbjcz7334a547pjxc0jwhq27nc4-python2.7-setuptools-40.2.0
copying path '/nix/store/ffjjy533rfy8l9qif1c7xc9qd9mcmvf4-libsodium-1.0.16-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/w2cdqjbjcz7334a547pjxc0jwhq27nc4-python2.7-setuptools-40.2.0' from 'https://cache.nixos.org'...
copying path '/nix/store/sb88r9crdhinhkm6vpxwzf5zmij86p8v-python3-3.6.6' from 'https://cache.nixos.org'...
copying path '/nix/store/9iymw7xp3g33drkkq78ln4i8iamrxwgr-python2.7-libnacl-1.6.1' from 'https://cache.nixos.org'...
copying path '/nix/store/minh73n2na8kpbavi9xp84c9d9gh39ia-python3.6-setuptools-40.2.0' from 'https://cache.nixos.org'...
copying path '/nix/store/q9s1j2kg6mbs8c5wiwpl5w7s0c737fqr-python3.6-libnacl-1.6.1' from 'https://cache.nixos.org'...
/nix/store/q9s1j2kg6mbs8c5wiwpl5w7s0c737fqr-python3.6-libnacl-1.6.1
/nix/store/9iymw7xp3g33drkkq78ln4i8iamrxwgr-python2.7-libnacl-1.6.1
```
