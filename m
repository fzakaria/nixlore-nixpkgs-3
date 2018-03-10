From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] proboscis: move to own file and fix homepage
Date: Sat, 10 Mar 2018 09:58:55 +0000
Message-ID: <36736.c372018111@nixpkgs.nixlore.dev>
In-Reply-To: <36736@nixpkgs.nixlore.dev>
References: <36736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36736#issuecomment-372018111
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36736&attempt_id=150eb643-793c-4bb3-8355-6f76b0eb30bc)

Partial log (click to expand)
```
Successfully installed proboscis-1.2.6.0
/tmp/nix-build-python3.6-proboscis-1.2.6.0.drv-0/proboscis-1.2.6.0
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/bh2mdmgh7bypz7fhf57wlbzyvfkhhn83-python3.6-proboscis-1.2.6.0
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/bh2mdmgh7bypz7fhf57wlbzyvfkhhn83-python3.6-proboscis-1.2.6.0/lib 
patching script interpreter paths in /nix/store/bh2mdmgh7bypz7fhf57wlbzyvfkhhn83-python3.6-proboscis-1.2.6.0
checking for references to /tmp/nix-build-python3.6-proboscis-1.2.6.0.drv-0 in /nix/store/bh2mdmgh7bypz7fhf57wlbzyvfkhhn83-python3.6-proboscis-1.2.6.0...
/nix/store/8cbc2mm92l27nd9nhd8wc41l424vws5g-python2.7-proboscis-1.2.6.0
/nix/store/bh2mdmgh7bypz7fhf57wlbzyvfkhhn83-python3.6-proboscis-1.2.6.0
```
