From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] [18.03] firefox-{esr,} 60
Date: Sat, 12 May 2018 09:08:19 +0000
Message-ID: <40396.c388541626@nixpkgs.nixlore.dev>
In-Reply-To: <40396@nixpkgs.nixlore.dev>
References: <40396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40396#issuecomment-388541626
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40396&attempt_id=65f7320f-6ef4-4fce-af40-e1555ba0b212)

Attempted: nspr, nss

Partial log (click to expand)
```
moduleSpec configdir='' certPrefix='' keyPrefix='' secmod='' flags=noCertDB, noModDB
Generate a DSA key pair ...
Moving /nix/store/0v2wsbdjcrxvj9iqvahzsfyj9xszbkcv-nss-3.36.1/bin to /nix/store/w6rdpi2znci6z0wjb4wq61gmp686zg3h-nss-3.36.1-tools/bin
rmdir: failed to remove '/nix/store/0v2wsbdjcrxvj9iqvahzsfyj9xszbkcv-nss-3.36.1': Directory not empty
Moving /nix/store/w6rdpi2znci6z0wjb4wq61gmp686zg3h-nss-3.36.1-tools/bin/nss-config to /nix/store/k1imnpsw08wspyvh2i0mjnxn4xxnihjy-nss-3.36.1-dev/bin/nss-config
rmdir: failed to remove '/nix/store/w6rdpi2znci6z0wjb4wq61gmp686zg3h-nss-3.36.1-tools/bin': Directory not empty
Moving /nix/store/0v2wsbdjcrxvj9iqvahzsfyj9xszbkcv-nss-3.36.1/lib/libcrmf.a to /nix/store/k1imnpsw08wspyvh2i0mjnxn4xxnihjy-nss-3.36.1-dev/lib/libcrmf.a
rmdir: failed to remove '/nix/store/0v2wsbdjcrxvj9iqvahzsfyj9xszbkcv-nss-3.36.1/lib': Directory not empty
/nix/store/zmqj9x444chy98avj5sf7i4vn3mgy51b-nspr-4.19
/nix/store/0v2wsbdjcrxvj9iqvahzsfyj9xszbkcv-nss-3.36.1
```
