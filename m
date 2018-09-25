From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] spectral: init at 2018-09-24; nheko: 0.5.0 -> 0.6.0 and bump dep mtxclient
Date: Tue, 25 Sep 2018 20:39:04 +0000
Message-ID: <47365.c424493283@nixpkgs.nixlore.dev>
In-Reply-To: <47365@nixpkgs.nixlore.dev>
References: <47365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47365#issuecomment-424493283
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47365&attempt_id=ba546437-2325-49a6-880f-938cfad31571)

Attempted: spectral

The following builds were skipped because they don't evaluate on x86_64-darwin: mtxclient, nheko

Partial log (click to expand)
```
/nix/store/hk2gibl7ka7nfzmlvqfra14lgccipzav-qtbase-5.11.1-dev/bin/qmake -install qinstall spectral.app /nix/store/fw5lx22s4v7gi0swmxf9sbh2zfab3jn0-spectral-2018-09-24/bin/spectral.app
strip /nix/store/fw5lx22s4v7gi0swmxf9sbh2zfab3jn0-spectral-2018-09-24/bin/spectral.app/Contents/MacOS/spectral
post-installation fixup
strip is /nix/store/4w56qihlrddav67p7d1vy5qkyayaqw11-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/fw5lx22s4v7gi0swmxf9sbh2zfab3jn0-spectral-2018-09-24/bin
patching script interpreter paths in /nix/store/fw5lx22s4v7gi0swmxf9sbh2zfab3jn0-spectral-2018-09-24
postPatchMkspecs
postPatchMkspecs
postPatchMkspecs
/nix/store/fw5lx22s4v7gi0swmxf9sbh2zfab3jn0-spectral-2018-09-24
```
