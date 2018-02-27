From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] move python packages owned by makefu into separate folders in python-modules
Date: Tue, 27 Feb 2018 22:40:20 +0000
Message-ID: <35842.c369052872@nixpkgs.nixlore.dev>
In-Reply-To: <35842@nixpkgs.nixlore.dev>
References: <35842@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35842#issuecomment-369052872
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35842&attempt_id=938ed218-8308-451f-8e7e-b47bba46e151)

Partial log (click to expand)
```
Requirement already satisfied: XStatic-jQuery in /nix/store/447q4kcsg3shh7303jvdl07w1z03q0md-python3.6-XStatic-jQuery-1.10.2.1/lib/python3.6/site-packages (from XStatic-jquery-ui==1.12.0.1)
Installing collected packages: XStatic-jquery-ui
Successfully installed XStatic-jquery-ui-1.12.0.1
/tmp/nix-build-python3.6-XStatic-jquery-ui-1.12.0.1.drv-0/XStatic-jquery-ui-1.12.0.1
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/i1zgwsdx4vw0sh7k5jxggnfifpnqphj2-python3.6-XStatic-jquery-ui-1.12.0.1
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/i1zgwsdx4vw0sh7k5jxggnfifpnqphj2-python3.6-XStatic-jquery-ui-1.12.0.1/lib 
patching script interpreter paths in /nix/store/i1zgwsdx4vw0sh7k5jxggnfifpnqphj2-python3.6-XStatic-jquery-ui-1.12.0.1
checking for references to /tmp/nix-build-python3.6-XStatic-jquery-ui-1.12.0.1.drv-0 in /nix/store/i1zgwsdx4vw0sh7k5jxggnfifpnqphj2-python3.6-XStatic-jquery-ui-1.12.0.1...
```
