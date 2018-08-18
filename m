From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] molden: 5.7 -> 5.8.2
Date: Sat, 18 Aug 2018 17:21:41 +0000
Message-ID: <45303.c414073370@nixpkgs.nixlore.dev>
In-Reply-To: <45303@nixpkgs.nixlore.dev>
References: <45303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45303#issuecomment-414073370
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That is strange. I can build it on NixOS 18.03.
For some reason it does not try execute the script `register_extension.sh`
```
shrinking /nix/store/42lc5bh4sgiil55na7lq6g5lq7acsgmn-molden-5.8.2/bin/ambfor
shrinking /nix/store/42lc5bh4sgiil55na7lq6g5lq7acsgmn-molden-5.8.2/bin/ambmd
shrinking /nix/store/42lc5bh4sgiil55na7lq6g5lq7acsgmn-molden-5.8.2/bin/surf
strip is /nix/store/553rihc190vsyy8b22iqcq25a6489h8y-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/42lc5bh4sgiil55na7lq6g5lq7acsgmn-molden-5.8.2/bin
patching script interpreter paths in /nix/store/42lc5bh4sgiil55na7lq6g5lq7acsgmn-molden-5.8.2
checking for references to /build in /nix/store/42lc5bh4sgiil55na7lq6g5lq7acsgmn-molden-5.8.2...
/nix/store/42lc5bh4sgiil55na7lq6g5lq7acsgmn-molden-5.8.2
```
