From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] glibc, ghc: disable PIE hardening when enabled by default (musl for now :))
Date: Thu, 15 Nov 2018 19:44:34 +0000
Message-ID: <50426.c439166203@nixpkgs.nixlore.dev>
In-Reply-To: <50426@nixpkgs.nixlore.dev>
References: <50426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50426#issuecomment-439166203
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50426&attempt_id=51c70198-9b23-4d8e-9270-e680212d1f67)

Attempted: ghc, glibc

Partial log (click to expand)
```
these paths will be fetched (113.60 MiB download, 1527.56 MiB unpacked):
  /nix/store/b2g750gih0drp1vb68x2si91iwmxqp5c-ghc-8.4.4-doc
  /nix/store/s9a8h6qqdmignsqphir5jyllr5ivf0p3-ghc-8.4.4
copying path '/nix/store/b2g750gih0drp1vb68x2si91iwmxqp5c-ghc-8.4.4-doc' from 'https://nix-cache.s3.amazonaws.com'...
copying path '/nix/store/s9a8h6qqdmignsqphir5jyllr5ivf0p3-ghc-8.4.4' from 'https://nix-cache.s3.amazonaws.com'...
/nix/store/s9a8h6qqdmignsqphir5jyllr5ivf0p3-ghc-8.4.4
/nix/store/g2yk54hifqlsjiha3szr4q3ccmdzyrdv-glibc-2.27
```
