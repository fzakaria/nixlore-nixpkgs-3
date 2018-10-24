From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] [18.09] firefox{,-bin}: 62.0.3 -> 63.0 & nss: 3.38-> 3.39
Date: Wed, 24 Oct 2018 16:57:57 +0000
Message-ID: <49044.c432741090@nixpkgs.nixlore.dev>
In-Reply-To: <49044@nixpkgs.nixlore.dev>
References: <49044@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49044#issuecomment-432741090
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49044&attempt_id=5a136c26-c619-4726-bdee-6e180084ae16)

Attempted: nss

Partial log (click to expand)
```
    b0 fc 51 91
moduleSpec configdir='' certPrefix='' keyPrefix='' secmod='' flags=noCertDB, noModDB
Generate a DSA key pair ...
Moving /nix/store/4p9g912p33lzijxiknwvfsrvapk1y58v-nss-3.39/bin to /nix/store/0j61vdcsc1fshjli50l5v7s3xc4hcfby-nss-3.39-tools/bin
rmdir: failed to remove '/nix/store/4p9g912p33lzijxiknwvfsrvapk1y58v-nss-3.39': Directory not empty
Moving /nix/store/0j61vdcsc1fshjli50l5v7s3xc4hcfby-nss-3.39-tools/bin/nss-config to /nix/store/vgw83k7p0cr51g1mkh01had81dzqfrbg-nss-3.39-dev/bin/nss-config
rmdir: failed to remove '/nix/store/0j61vdcsc1fshjli50l5v7s3xc4hcfby-nss-3.39-tools/bin': Directory not empty
Moving /nix/store/4p9g912p33lzijxiknwvfsrvapk1y58v-nss-3.39/lib/libcrmf.a to /nix/store/vgw83k7p0cr51g1mkh01had81dzqfrbg-nss-3.39-dev/lib/libcrmf.a
rmdir: failed to remove '/nix/store/4p9g912p33lzijxiknwvfsrvapk1y58v-nss-3.39/lib': Directory not empty
/nix/store/4p9g912p33lzijxiknwvfsrvapk1y58v-nss-3.39
```
