From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pijul: 0.8.0 -> 0.10.0
Date: Sun, 28 Oct 2018 22:28:48 +0000
Message-ID: <49331.c433747564@nixpkgs.nixlore.dev>
In-Reply-To: <49331@nixpkgs.nixlore.dev>
References: <49331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49331#issuecomment-433747564
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49331&attempt_id=df1fa52e-88df-46e2-b38d-d0585020f221)

Attempted: pijul

Partial log (click to expand)
```
273 |         let path = std::env::home_dir().unwrap().join(".ssh").join("known_hosts");
    |                    ^^^^^^^^^^^^^^^^^^

    Finished release [optimized] target(s) in 6m 14s
installing
post-installation fixup
strip is /nix/store/g5r4apl0za012ffs6ladinwa5w0m1l3k-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/1lhmnd82qpxy70ll8w4lb0mhl2llbml0-pijul-0.10.0/bin
patching script interpreter paths in /nix/store/1lhmnd82qpxy70ll8w4lb0mhl2llbml0-pijul-0.10.0
/nix/store/1lhmnd82qpxy70ll8w4lb0mhl2llbml0-pijul-0.10.0
```
