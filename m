From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] [18.03] firefox-{esr,} 60
Date: Sat, 12 May 2018 08:40:51 +0000
Message-ID: <40396.c388540229@nixpkgs.nixlore.dev>
In-Reply-To: <40396@nixpkgs.nixlore.dev>
References: <40396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40396#issuecomment-388540229
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40396&attempt_id=8cf34a14-56b5-4d54-a02e-455512d2b3d5)

Attempted: nspr, nss

Partial log (click to expand)
```
moduleSpec configdir='' certPrefix='' keyPrefix='' secmod='' flags=noCertDB, noModDB
Generate a DSA key pair ...
Moving /nix/store/4hw5zb26hwqva0f2rghbkmsan4fi9212-nss-3.36.1/bin to /nix/store/q8qrj23zkkfnhzw0apiracsshk1w7850-nss-3.36.1-tools/bin
rmdir: failed to remove '/nix/store/4hw5zb26hwqva0f2rghbkmsan4fi9212-nss-3.36.1': Directory not empty
Moving /nix/store/q8qrj23zkkfnhzw0apiracsshk1w7850-nss-3.36.1-tools/bin/nss-config to /nix/store/bng930ck241l44fabkdp7xkzyna66pjn-nss-3.36.1-dev/bin/nss-config
rmdir: failed to remove '/nix/store/q8qrj23zkkfnhzw0apiracsshk1w7850-nss-3.36.1-tools/bin': Directory not empty
Moving /nix/store/4hw5zb26hwqva0f2rghbkmsan4fi9212-nss-3.36.1/lib/libcrmf.a to /nix/store/bng930ck241l44fabkdp7xkzyna66pjn-nss-3.36.1-dev/lib/libcrmf.a
rmdir: failed to remove '/nix/store/4hw5zb26hwqva0f2rghbkmsan4fi9212-nss-3.36.1/lib': Directory not empty
/nix/store/833hms4620zqlhw5ggxza69kp98q8sal-nspr-4.19
/nix/store/4hw5zb26hwqva0f2rghbkmsan4fi9212-nss-3.36.1
```
