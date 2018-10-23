From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] firefox{,bin}: 62.0.3 -> 63.0 & nss: 3.38-> 3.39
Date: Tue, 23 Oct 2018 08:53:36 +0000
Message-ID: <48862.c432157795@nixpkgs.nixlore.dev>
In-Reply-To: <48862@nixpkgs.nixlore.dev>
References: <48862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48862#issuecomment-432157795
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48862&attempt_id=3077714a-ce03-41eb-ab5a-d1ec9d655b77)

Attempted: nss

Partial log (click to expand)
```
    23 a6 a8 db
moduleSpec configdir='' certPrefix='' keyPrefix='' secmod='' flags=noCertDB, noModDB
Generate a DSA key pair ...
Moving /nix/store/k8vvvaisfmh6m8gdpi2aclgbj4fjxjr7-nss-3.39/bin to /nix/store/b819wicyn21rykg8qjklh90ww4kjj12s-nss-3.39-tools/bin
rmdir: failed to remove '/nix/store/k8vvvaisfmh6m8gdpi2aclgbj4fjxjr7-nss-3.39': Directory not empty
Moving /nix/store/b819wicyn21rykg8qjklh90ww4kjj12s-nss-3.39-tools/bin/nss-config to /nix/store/97dcvq0b2dnvxhy857csw1fp4m533m8d-nss-3.39-dev/bin/nss-config
rmdir: failed to remove '/nix/store/b819wicyn21rykg8qjklh90ww4kjj12s-nss-3.39-tools/bin': Directory not empty
Moving /nix/store/k8vvvaisfmh6m8gdpi2aclgbj4fjxjr7-nss-3.39/lib/libcrmf.a to /nix/store/97dcvq0b2dnvxhy857csw1fp4m533m8d-nss-3.39-dev/lib/libcrmf.a
rmdir: failed to remove '/nix/store/k8vvvaisfmh6m8gdpi2aclgbj4fjxjr7-nss-3.39/lib': Directory not empty
/nix/store/k8vvvaisfmh6m8gdpi2aclgbj4fjxjr7-nss-3.39
```
