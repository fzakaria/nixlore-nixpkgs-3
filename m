From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] move python packages owned by makefu into separate folders in python-modules
Date: Wed, 28 Feb 2018 03:50:21 +0000
Message-ID: <35842.c369112752@nixpkgs.nixlore.dev>
In-Reply-To: <35842@nixpkgs.nixlore.dev>
References: <35842@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35842#issuecomment-369112752
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35842&attempt_id=82b7c750-8a8a-424e-83f5-c119183173b0)

Partial log (click to expand)
```
Requirement already satisfied: XStatic-jQuery in /nix/store/37iahdr8zz996a3i57v56mpwg9wmw0md-python3.6-XStatic-jQuery-1.10.2.1/lib/python3.6/site-packages (from XStatic-jquery-ui==1.12.0.1)
Installing collected packages: XStatic-jquery-ui
Successfully installed XStatic-jquery-ui-1.12.0.1
/build/XStatic-jquery-ui-1.12.0.1
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/12ylfn6xwxknnpwzyp2id0qv25dpq77y-python3.6-XStatic-jquery-ui-1.12.0.1
strip is /nix/store/viv0il4zpdqj4p7yamwbmn2k9pb8dcnv-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/12ylfn6xwxknnpwzyp2id0qv25dpq77y-python3.6-XStatic-jquery-ui-1.12.0.1/lib
patching script interpreter paths in /nix/store/12ylfn6xwxknnpwzyp2id0qv25dpq77y-python3.6-XStatic-jquery-ui-1.12.0.1
checking for references to /build in /nix/store/12ylfn6xwxknnpwzyp2id0qv25dpq77y-python3.6-XStatic-jquery-ui-1.12.0.1...
```
