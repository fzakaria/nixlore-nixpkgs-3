From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.sabyenc: init at 2.3.3
Date: Sat, 28 Jul 2018 03:51:27 +0000
Message-ID: <44152.c408580279@nixpkgs.nixlore.dev>
In-Reply-To: <44152@nixpkgs.nixlore.dev>
References: <44152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44152#issuecomment-408580279
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44152&attempt_id=6130df3d-2f63-4790-b15e-3fc56b7582f3)

Attempted: python2.pkgs.sabyenc, python3.pkgs.sabyenc

The following builds were skipped because they don't evaluate on x86_64-darwin: sabnzbd

Partial log (click to expand)
```
Processing ./sabyenc-3.3.5-cp36-cp36m-macosx_10_6_x86_64.whl
Installing collected packages: sabyenc
Successfully installed sabyenc-3.3.5
/private/tmp/nix-build-python3.6-sabyenc-3.3.5.drv-0/sabyenc-3.3.5
post-installation fixup
strip is /nix/store/sixx1lfy97125f6hxymbwn64cb8z62p3-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/ac5w1h7fp43hzr29xqj9w12vrh7h29w5-python3.6-sabyenc-3.3.5/lib
patching script interpreter paths in /nix/store/ac5w1h7fp43hzr29xqj9w12vrh7h29w5-python3.6-sabyenc-3.3.5
/nix/store/3m3ix24g7yl294zw1xxla49fa9zjichc-python2.7-sabyenc-3.3.5
/nix/store/ac5w1h7fp43hzr29xqj9w12vrh7h29w5-python3.6-sabyenc-3.3.5
```
