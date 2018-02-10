From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] openmpi: 1.10.7->3.0.0, add markuskowa as maintainer
Date: Sat, 10 Feb 2018 10:02:33 +0000
Message-ID: <34065.c364640451@nixpkgs.nixlore.dev>
In-Reply-To: <34065@nixpkgs.nixlore.dev>
References: <34065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34065#issuecomment-364640451
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.gsc.io/?key=nixos/nixpkgs.34065&attempt_id=a4b46e1a-ef38-48b5-80c8-d57b35a5ce63)

Partial log (click to expand)
```
shrinking /nix/store/vdx65k8cr0gbw33rzj5rdk9wbssag91l-openmpi-3.0.0/bin/orte-info
shrinking /nix/store/vdx65k8cr0gbw33rzj5rdk9wbssag91l-openmpi-3.0.0/bin/orte-server
shrinking /nix/store/vdx65k8cr0gbw33rzj5rdk9wbssag91l-openmpi-3.0.0/bin/orte-dvm
shrinking /nix/store/vdx65k8cr0gbw33rzj5rdk9wbssag91l-openmpi-3.0.0/bin/ompi_info
shrinking /nix/store/vdx65k8cr0gbw33rzj5rdk9wbssag91l-openmpi-3.0.0/bin/oshmem_info
gzipping man pages under /nix/store/vdx65k8cr0gbw33rzj5rdk9wbssag91l-openmpi-3.0.0/share/man/
strip is /nix/store/5qj61lcvzlap87rf6blvf8p577d482bv-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/vdx65k8cr0gbw33rzj5rdk9wbssag91l-openmpi-3.0.0/lib  /nix/store/vdx65k8cr0gbw33rzj5rdk9wbssag91l-openmpi-3.0.0/bin
patching script interpreter paths in /nix/store/vdx65k8cr0gbw33rzj5rdk9wbssag91l-openmpi-3.0.0
checking for references to /build in /nix/store/vdx65k8cr0gbw33rzj5rdk9wbssag91l-openmpi-3.0.0...
```
