From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dnsmasq: 2.79 -> 2.80
Date: Sat, 10 Nov 2018 11:35:57 +0000
Message-ID: <50160.c437577713@nixpkgs.nixlore.dev>
In-Reply-To: <50160@nixpkgs.nixlore.dev>
References: <50160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50160#issuecomment-437577713
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50160&attempt_id=fd7f7383-008a-4248-a67f-d7294d8f89f3)

Attempted: dnsmasq

Partial log (click to expand)
```
shrinking /nix/store/9qnbc4539mg9i539dm8bp9r50ss2qcs5-dnsmasq-2.80/bin/dhcp_release6
shrinking /nix/store/9qnbc4539mg9i539dm8bp9r50ss2qcs5-dnsmasq-2.80/bin/dhcp_release
shrinking /nix/store/9qnbc4539mg9i539dm8bp9r50ss2qcs5-dnsmasq-2.80/bin/dhcp_lease_time
shrinking /nix/store/9qnbc4539mg9i539dm8bp9r50ss2qcs5-dnsmasq-2.80/bin/dnsmasq
gzipping man pages under /nix/store/9qnbc4539mg9i539dm8bp9r50ss2qcs5-dnsmasq-2.80/share/man/
strip is /nix/store/426i2d272x6c8j4shwl1377xj2cf1ijj-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/9qnbc4539mg9i539dm8bp9r50ss2qcs5-dnsmasq-2.80/bin
patching script interpreter paths in /nix/store/9qnbc4539mg9i539dm8bp9r50ss2qcs5-dnsmasq-2.80
checking for references to /build in /nix/store/9qnbc4539mg9i539dm8bp9r50ss2qcs5-dnsmasq-2.80...
/nix/store/9qnbc4539mg9i539dm8bp9r50ss2qcs5-dnsmasq-2.80
```
