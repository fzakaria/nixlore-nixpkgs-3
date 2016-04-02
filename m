From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Relase nixexpr should be put in to S3 / served through CloudFront
Date: Sat, 02 Apr 2016 23:09:53 +0000
Message-ID: <14411@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14411
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Downloading from nixos.org is fairly slow, whereas from cloudfront I get several MB/s.

```
$  nix-prefetch-url https://nixos.org/releases/nixos/16.03/nixos-16.03.498.f8a5d1e/nixexprs.tar.xz
downloading ‘https://nixos.org/releases/nixos/16.03/nixos-16.03.498.f8a5d1e/nixexprs.tar.xz’... [6864/6912 KiB, 33.5 KiB/s]
path is ‘/nix/store/q0c5vxi8sy5svz3x2m5z6prr0x206hj9-nixexprs.tar.xz’
0gwqm9snm779gmpcyz01j81j8xafn07jvx35qxhcrdanb0b1j83z
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/14411
