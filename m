From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tevent: 0.9.36 -> 0.9.37
Date: Fri, 13 Jul 2018 01:58:09 +0000
Message-ID: <43451.c404702526@nixpkgs.nixlore.dev>
In-Reply-To: <43451@nixpkgs.nixlore.dev>
References: <43451@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43451#issuecomment-404702526
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43451&attempt_id=860c9de4-4c3a-4ea1-a642-8a2ce577c78c)

Attempted: tevent

Partial log (click to expand)
```
* symlink /nix/store/hcl99wx8nv49lsyf1ldry6q31yli2586-tevent-0.9.37/lib/libtevent.dylib (-> libtevent.0.9.37.dylib)
* installing bin/default/-tevent.inst.so as /nix/store/hcl99wx8nv49lsyf1ldry6q31yli2586-tevent-0.9.37/lib/python2.7/site-packages/_tevent.so
* installing tevent.h as /nix/store/hcl99wx8nv49lsyf1ldry6q31yli2586-tevent-0.9.37/include/tevent.h
Waf: Leaving directory `/private/tmp/nix-build-tevent-0.9.37.drv-0/tevent-0.9.37/bin'
'install' finished successfully (0.153s)
post-installation fixup
strip is /nix/store/7ddbq63v97nk8gkbf7gcsfmby37h6gbl-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/hcl99wx8nv49lsyf1ldry6q31yli2586-tevent-0.9.37/lib
patching script interpreter paths in /nix/store/hcl99wx8nv49lsyf1ldry6q31yli2586-tevent-0.9.37
/nix/store/hcl99wx8nv49lsyf1ldry6q31yli2586-tevent-0.9.37
```
