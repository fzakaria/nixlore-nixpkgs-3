From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openshift: 3.10 -> 3.11
Date: Thu, 01 Nov 2018 23:35:21 +0000
Message-ID: <49613.c435222061@nixpkgs.nixlore.dev>
In-Reply-To: <49613@nixpkgs.nixlore.dev>
References: <49613@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49613#issuecomment-435222061
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49613&attempt_id=e27431db-65a7-4c3e-a9e8-45bd591319f8)

Attempted: openshift

Partial log (click to expand)
```
warning: GOPATH set to GOROOT (/nix/store/gjgfp0k69kbhz4r4p97qr650z4p2cgnb-go-1.10.3/share/go) has no effect
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/f9m9hrmpzshhi830jhh61bq1lb5z4pan-openshift-origin-3.11.0
shrinking /nix/store/f9m9hrmpzshhi830jhh61bq1lb5z4pan-openshift-origin-3.11.0/bin/oc
shrinking /nix/store/f9m9hrmpzshhi830jhh61bq1lb5z4pan-openshift-origin-3.11.0/bin/openshift
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/f9m9hrmpzshhi830jhh61bq1lb5z4pan-openshift-origin-3.11.0/bin
patching script interpreter paths in /nix/store/f9m9hrmpzshhi830jhh61bq1lb5z4pan-openshift-origin-3.11.0
checking for references to /build in /nix/store/f9m9hrmpzshhi830jhh61bq1lb5z4pan-openshift-origin-3.11.0...
/nix/store/f9m9hrmpzshhi830jhh61bq1lb5z4pan-openshift-origin-3.11.0
```
