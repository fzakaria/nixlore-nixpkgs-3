From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] spectral: init at 2018-09-24; nheko: 0.5.0 -> 0.6.0 and bump dep mtxclient
Date: Tue, 25 Sep 2018 20:42:30 +0000
Message-ID: <47365.c424494387@nixpkgs.nixlore.dev>
In-Reply-To: <47365@nixpkgs.nixlore.dev>
References: <47365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47365#issuecomment-424494387
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47365&attempt_id=a72bf20f-4c3e-45cf-9c04-89d941cad7c5)

Attempted: mtxclient, nheko, spectral

Partial log (click to expand)
```
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/rgqfli487zfvzih6d6yh90zj4bcw5par-spectral-2018-09-24/bin
patching script interpreter paths in /nix/store/rgqfli487zfvzih6d6yh90zj4bcw5par-spectral-2018-09-24
checking for references to /build in /nix/store/rgqfli487zfvzih6d6yh90zj4bcw5par-spectral-2018-09-24...
postPatchMkspecs
postPatchMkspecs
postPatchMkspecs
/nix/store/9b69n2qhcfdqb674cfggsgfbcw8w8szq-mtxclient-0.2.0
/nix/store/af3s15hyac6wvn8hj6bdcp6v674qix1l-nheko-0.6.0
/nix/store/rgqfli487zfvzih6d6yh90zj4bcw5par-spectral-2018-09-24
```
