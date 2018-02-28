From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openshot-qt: 2.3.4 -> 2.4.1
Date: Wed, 28 Feb 2018 09:50:31 +0000
Message-ID: <35940.c369185775@nixpkgs.nixlore.dev>
In-Reply-To: <35940@nixpkgs.nixlore.dev>
References: <35940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35940#issuecomment-369185775
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35940&attempt_id=47bda90a-6132-4ed9-acbf-09ca39a70e2c)

Partial log (click to expand)
```
/build/requests-2.18.4
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/7wvn4ljg186ym4dx812sajigw49pnn88-python3.6-requests-2.18.4
strip is /nix/store/viv0il4zpdqj4p7yamwbmn2k9pb8dcnv-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/7wvn4ljg186ym4dx812sajigw49pnn88-python3.6-requests-2.18.4/lib
patching script interpreter paths in /nix/store/7wvn4ljg186ym4dx812sajigw49pnn88-python3.6-requests-2.18.4
checking for references to /build in /nix/store/7wvn4ljg186ym4dx812sajigw49pnn88-python3.6-requests-2.18.4...
strip is /nix/store/viv0il4zpdqj4p7yamwbmn2k9pb8dcnv-binutils-2.28.1/bin/strip
cannot build derivation '/nix/store/9vl6801i9kyvdkfp3xlkgwvp7ilxibqy-openshot-qt-2.4.1.drv': 3 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/9vl6801i9kyvdkfp3xlkgwvp7ilxibqy-openshot-qt-2.4.1.drv' failed
```
