From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hiawatha: 10.8.1 -> 10.8.3
Date: Sat, 10 Nov 2018 02:27:01 +0000
Message-ID: <50104.c437551286@nixpkgs.nixlore.dev>
In-Reply-To: <50104@nixpkgs.nixlore.dev>
References: <50104@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50104#issuecomment-437551286
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50104&attempt_id=05688c11-3548-4e86-add9-3e485877f84e)

Attempted: hiawatha

Partial log (click to expand)
```
-- Installing: /nix/store/awa3bgpqk177lz1lh2c165cvkivms1ip-hiawatha-10.8.3/var/log/hiawatha
-- Installing: /nix/store/awa3bgpqk177lz1lh2c165cvkivms1ip-hiawatha-10.8.3/var/run
-- Installing: /nix/store/awa3bgpqk177lz1lh2c165cvkivms1ip-hiawatha-10.8.3/var/lib/hiawatha
post-installation fixup
gzipping man pages under /nix/store/awa3bgpqk177lz1lh2c165cvkivms1ip-hiawatha-10.8.3/share/man/
strip is /nix/store/g5r4apl0za012ffs6ladinwa5w0m1l3k-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/awa3bgpqk177lz1lh2c165cvkivms1ip-hiawatha-10.8.3/bin  /nix/store/awa3bgpqk177lz1lh2c165cvkivms1ip-hiawatha-10.8.3/sbin
patching script interpreter paths in /nix/store/awa3bgpqk177lz1lh2c165cvkivms1ip-hiawatha-10.8.3
moving /nix/store/awa3bgpqk177lz1lh2c165cvkivms1ip-hiawatha-10.8.3/sbin/* to /nix/store/awa3bgpqk177lz1lh2c165cvkivms1ip-hiawatha-10.8.3/bin
/nix/store/awa3bgpqk177lz1lh2c165cvkivms1ip-hiawatha-10.8.3
```
