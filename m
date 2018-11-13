From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Disable PIE hardening in more places
Date: Tue, 13 Nov 2018 03:18:07 +0000
Message-ID: <50295.c438117411@nixpkgs.nixlore.dev>
In-Reply-To: <50295@nixpkgs.nixlore.dev>
References: <50295@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50295#issuecomment-438117411
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50295&attempt_id=bf842fcd-55f2-4d57-a0e0-d42f79b5df09)

Attempted: libxml2

Partial log (click to expand)
```
these paths will be fetched (0.03 MiB download, 0.09 MiB unpacked):
  /nix/store/fy1lmal54cgkr714fv1iy3m5wprjks2h-libxml2-2.9.8-bin
copying path '/nix/store/fy1lmal54cgkr714fv1iy3m5wprjks2h-libxml2-2.9.8-bin' from 'https://cache.nixos.org'...
/nix/store/fy1lmal54cgkr714fv1iy3m5wprjks2h-libxml2-2.9.8-bin
```
