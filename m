From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] firefox-esr-60: 60.2.2 -> 60.3.0 [critical security fixes]
Date: Wed, 07 Nov 2018 10:30:04 +0000
Message-ID: <49690.c436578489@nixpkgs.nixlore.dev>
In-Reply-To: <49690@nixpkgs.nixlore.dev>
References: <49690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49690#issuecomment-436578489
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49690&attempt_id=b6eb4205-8a31-42df-9d24-cfc13d4a2829)

Attempted: firefox-esr-60

Partial log (click to expand)
```
 0:07.26     errread, errwrite)
 0:07.26   File "/nix/store/c6mnc84yva1wa85nzjfha6mxfsk6qbg7-python-2.7.15/lib/python2.7/subprocess.py", line 1047, in _execute_child
 0:07.26     raise child_exception
 0:07.26 OSError: [Errno 2] No such file or directory
 0:07.29 *** Fix above errors and then restart with\
 0:07.29                "/nix/store/f5aw0jl41r3nydav2mprvd2zyb76hg92-gnumake-4.2.1/bin/make -f client.mk build"
 0:07.29 make: *** [client.mk:149: configure] Error 1
builder for '/nix/store/xy2q351kpvrvrb62736bm81754fi6v74-firefox-esr-unwrapped-60.3.0esr.drv' failed with exit code 2
cannot build derivation '/nix/store/x5dw982sw8mgfkwdid9if2cbc6j8hgwm-Firefox-60.3.0esr.drv': 1 dependencies couldn't be built
error: build of '/nix/store/x5dw982sw8mgfkwdid9if2cbc6j8hgwm-Firefox-60.3.0esr.drv' failed
```
