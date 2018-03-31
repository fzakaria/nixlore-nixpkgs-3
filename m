From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gdcm: 2.8.4 -> 2.8.5
Date: Sat, 31 Mar 2018 18:44:50 +0000
Message-ID: <38243.c377714510@nixpkgs.nixlore.dev>
In-Reply-To: <38243@nixpkgs.nixlore.dev>
References: <38243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38243#issuecomment-377714510
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38243&attempt_id=7d957fe8-ae15-4a16-9147-4e6fb3e6975e)

Attempted: gdcm

Partial log (click to expand)
```
shrinking /nix/store/cf5kl8fsqvbqvmd7n5igjix53b2w2ghf-gdcm-2.8.5/lib/libgdcmcharls.so.1.1
shrinking /nix/store/cf5kl8fsqvbqvmd7n5igjix53b2w2ghf-gdcm-2.8.5/lib/libgdcmopenjp2.so.2.1.1
shrinking /nix/store/cf5kl8fsqvbqvmd7n5igjix53b2w2ghf-gdcm-2.8.5/lib/libgdcmexpat.so.2.0.0
shrinking /nix/store/cf5kl8fsqvbqvmd7n5igjix53b2w2ghf-gdcm-2.8.5/lib/libgdcmjpeg16.so.2.8.5
shrinking /nix/store/cf5kl8fsqvbqvmd7n5igjix53b2w2ghf-gdcm-2.8.5/lib/libgdcmjpeg12.so.2.8.5
shrinking /nix/store/cf5kl8fsqvbqvmd7n5igjix53b2w2ghf-gdcm-2.8.5/lib/libgdcmjpeg8.so.2.8.5
strip is /nix/store/3zq400fri5dv7d30lpxlqm2v9y1iis6j-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/cf5kl8fsqvbqvmd7n5igjix53b2w2ghf-gdcm-2.8.5/lib  /nix/store/cf5kl8fsqvbqvmd7n5igjix53b2w2ghf-gdcm-2.8.5/bin
patching script interpreter paths in /nix/store/cf5kl8fsqvbqvmd7n5igjix53b2w2ghf-gdcm-2.8.5
checking for references to /build in /nix/store/cf5kl8fsqvbqvmd7n5igjix53b2w2ghf-gdcm-2.8.5...
```
