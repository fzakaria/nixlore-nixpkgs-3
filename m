From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openshift: Fix path to mount and findmnt command
Date: Thu, 31 May 2018 07:13:47 +0000
Message-ID: <41272.c393432308@nixpkgs.nixlore.dev>
In-Reply-To: <41272@nixpkgs.nixlore.dev>
References: <41272@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41272#issuecomment-393432308
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41272&attempt_id=2db8967e-19f7-4fad-a9c2-ef37289eda46)

Attempted: openshift

Partial log (click to expand)
```
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/cngjj5p874jlw3qk72hflns23vshcncx-openshift-origin-3.9.0
shrinking /nix/store/cngjj5p874jlw3qk72hflns23vshcncx-openshift-origin-3.9.0/bin/oc
shrinking /nix/store/cngjj5p874jlw3qk72hflns23vshcncx-openshift-origin-3.9.0/bin/openshift
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/cngjj5p874jlw3qk72hflns23vshcncx-openshift-origin-3.9.0/bin
patching script interpreter paths in /nix/store/cngjj5p874jlw3qk72hflns23vshcncx-openshift-origin-3.9.0
checking for references to /build in /nix/store/cngjj5p874jlw3qk72hflns23vshcncx-openshift-origin-3.9.0...
/nix/store/cngjj5p874jlw3qk72hflns23vshcncx-openshift-origin-3.9.0
```
