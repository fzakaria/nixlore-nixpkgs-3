From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cytoscape: 3.5.1 -> 3.6.0
Date: Sun, 14 Jan 2018 17:07:41 +0000
Message-ID: <33840.r88688687@nixpkgs.nixlore.dev>
In-Reply-To: <33840@nixpkgs.nixlore.dev>
References: <33840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33840#pullrequestreview-88688687
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success for system: x86_64-linux

```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/7jqfcrb0q0xlmxyywf5b4cfby2g10sbp-cytoscape-3.6.0
strip is /nix/store/wxn5gn8amxm1w0ikcx4gbs8a17wvss4j-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/7jqfcrb0q0xlmxyywf5b4cfby2g10sbp-cytoscape-3.6.0/bin 
patching script interpreter paths in /nix/store/7jqfcrb0q0xlmxyywf5b4cfby2g10sbp-cytoscape-3.6.0
/nix/store/7jqfcrb0q0xlmxyywf5b4cfby2g10sbp-cytoscape-3.6.0/share/framework/bin/karaf: interpreter directive changed from "/bin/sh" to "/nix/store/nkq0n2m4shlbdvdq0qijib5zyzgmn0vq-bash-4.4-p12/bin/sh"
/nix/store/7jqfcrb0q0xlmxyywf5b4cfby2g10sbp-cytoscape-3.6.0/share/.cytoscape.sh-wrapped: interpreter directive changed from "/bin/bash" to "/nix/store/nkq0n2m4shlbdvdq0qijib5zyzgmn0vq-bash-4.4-p12/bin/bash"
/nix/store/7jqfcrb0q0xlmxyywf5b4cfby2g10sbp-cytoscape-3.6.0/share/gen_vmoptions.sh: interpreter directive changed from "/bin/sh" to "/nix/store/nkq0n2m4shlbdvdq0qijib5zyzgmn0vq-bash-4.4-p12/bin/sh"
checking for references to /tmp/nix-build-cytoscape-3.6.0.drv-0 in /nix/store/7jqfcrb0q0xlmxyywf5b4cfby2g10sbp-cytoscape-3.6.0...
/nix/store/7jqfcrb0q0xlmxyywf5b4cfby2g10sbp-cytoscape-3.6.0
```
