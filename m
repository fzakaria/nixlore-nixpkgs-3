From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Firefox 61
Date: Tue, 26 Jun 2018 22:16:54 +0000
Message-ID: <42631.c400480773@nixpkgs.nixlore.dev>
In-Reply-To: <42631@nixpkgs.nixlore.dev>
References: <42631@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42631#issuecomment-400480773
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42631&attempt_id=3cf2be14-fc05-4bc6-8d82-fa31da1b22e8)

Attempted: nss

Partial log (click to expand)
```
    c7 ab 40 68
moduleSpec configdir='' certPrefix='' keyPrefix='' secmod='' flags=noCertDB, noModDB
Generate a DSA key pair ...
Moving /nix/store/mvkh0yh09vwjac685c89309dmkpvkqk5-nss-3.38/bin to /nix/store/scyqzjph98kkgy1s8w00zxlidx1a4zg5-nss-3.38-tools/bin
rmdir: failed to remove '/nix/store/mvkh0yh09vwjac685c89309dmkpvkqk5-nss-3.38': Directory not empty
Moving /nix/store/scyqzjph98kkgy1s8w00zxlidx1a4zg5-nss-3.38-tools/bin/nss-config to /nix/store/8c7baa4rsh931m4344r8q345pjkvmaz8-nss-3.38-dev/bin/nss-config
rmdir: failed to remove '/nix/store/scyqzjph98kkgy1s8w00zxlidx1a4zg5-nss-3.38-tools/bin': Directory not empty
Moving /nix/store/mvkh0yh09vwjac685c89309dmkpvkqk5-nss-3.38/lib/libcrmf.a to /nix/store/8c7baa4rsh931m4344r8q345pjkvmaz8-nss-3.38-dev/lib/libcrmf.a
rmdir: failed to remove '/nix/store/mvkh0yh09vwjac685c89309dmkpvkqk5-nss-3.38/lib': Directory not empty
/nix/store/mvkh0yh09vwjac685c89309dmkpvkqk5-nss-3.38
```
