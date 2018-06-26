From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Firefox 61
Date: Tue, 26 Jun 2018 22:17:28 +0000
Message-ID: <42631.c400480918@nixpkgs.nixlore.dev>
In-Reply-To: <42631@nixpkgs.nixlore.dev>
References: <42631@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42631#issuecomment-400480918
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42631&attempt_id=51cca1c7-efe2-44e6-a1e9-377e70cb783b)

Attempted: nss

Partial log (click to expand)
```
    79 24 0e 18
moduleSpec configdir='' certPrefix='' keyPrefix='' secmod='' flags=noCertDB, noModDB
Generate a DSA key pair ...
Moving /nix/store/kwajd1226yz98lvpkrkn6cpiq07n8dql-nss-3.38/bin to /nix/store/4qzrwhfad1p6m50r3vn6ix495np63snr-nss-3.38-tools/bin
rmdir: failed to remove '/nix/store/kwajd1226yz98lvpkrkn6cpiq07n8dql-nss-3.38': Directory not empty
Moving /nix/store/4qzrwhfad1p6m50r3vn6ix495np63snr-nss-3.38-tools/bin/nss-config to /nix/store/4mp6hyis4wwj1ffsnn6y740n1ry7qvic-nss-3.38-dev/bin/nss-config
rmdir: failed to remove '/nix/store/4qzrwhfad1p6m50r3vn6ix495np63snr-nss-3.38-tools/bin': Directory not empty
Moving /nix/store/kwajd1226yz98lvpkrkn6cpiq07n8dql-nss-3.38/lib/libcrmf.a to /nix/store/4mp6hyis4wwj1ffsnn6y740n1ry7qvic-nss-3.38-dev/lib/libcrmf.a
rmdir: failed to remove '/nix/store/kwajd1226yz98lvpkrkn6cpiq07n8dql-nss-3.38/lib': Directory not empty
/nix/store/kwajd1226yz98lvpkrkn6cpiq07n8dql-nss-3.38
```
