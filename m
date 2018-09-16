From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.libnacl: fix build on darwin
Date: Sun, 16 Sep 2018 08:22:14 +0000
Message-ID: <46731.c421722359@nixpkgs.nixlore.dev>
In-Reply-To: <46731@nixpkgs.nixlore.dev>
References: <46731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46731#issuecomment-421722359
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46731&attempt_id=2f66a2d0-9b9c-4a05-9d12-ccd5bbeb9fc6)

Attempted: python36Packages.libnacl, python27Packages.libnacl

Partial log (click to expand)
```
these paths will be fetched (0.04 MiB download, 0.23 MiB unpacked):
  /nix/store/0vckpim47m092d8193w2vqhlj610s18k-python3.6-libnacl-1.6.1
  /nix/store/30rbkv0bx8f2a58yz88ysg39csc6bbg2-python2.7-libnacl-1.6.1
copying path '/nix/store/30rbkv0bx8f2a58yz88ysg39csc6bbg2-python2.7-libnacl-1.6.1' from 'https://cache.nixos.org'...
copying path '/nix/store/0vckpim47m092d8193w2vqhlj610s18k-python3.6-libnacl-1.6.1' from 'https://cache.nixos.org'...
/nix/store/0vckpim47m092d8193w2vqhlj610s18k-python3.6-libnacl-1.6.1
/nix/store/30rbkv0bx8f2a58yz88ysg39csc6bbg2-python2.7-libnacl-1.6.1
```
