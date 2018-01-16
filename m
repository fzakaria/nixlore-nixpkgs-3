From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] julia: 0.6.0 -> 0.6.2
Date: Tue, 16 Jan 2018 19:55:42 +0000
Message-ID: <33945.r89228245@nixpkgs.nixlore.dev>
In-Reply-To: <33945@nixpkgs.nixlore.dev>
References: <33945@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33945#pullrequestreview-89228245
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success for system: x86_64-linux

```
/tmp/nix-build-julia-0.6.2.drv-0/source/contrib/install.sh 644 /tmp/nix-build-julia-0.6.2.drv-0/source/contrib/julia.appdata.xml /nix/store/h7jvldrvk3j33d8sz8lz6bgx4iram5rm-julia-0.6.2/share/appdata/
# Update RPATH entries and JL_SYSTEM_IMAGE_PATH if ../lib/julia != ../lib/julia
mkdir -p /nix/store/h7jvldrvk3j33d8sz8lz6bgx4iram5rm-julia-0.6.2/etc
cp -R /tmp/nix-build-julia-0.6.2.drv-0/source/usr/etc/julia /nix/store/h7jvldrvk3j33d8sz8lz6bgx4iram5rm-julia-0.6.2/etc/
post-installation fixup
gzipping man pages under /nix/store/h7jvldrvk3j33d8sz8lz6bgx4iram5rm-julia-0.6.2/share/man/
patching script interpreter paths in /nix/store/h7jvldrvk3j33d8sz8lz6bgx4iram5rm-julia-0.6.2
checking for references to /tmp/nix-build-julia-0.6.2.drv-0 in /nix/store/h7jvldrvk3j33d8sz8lz6bgx4iram5rm-julia-0.6.2...
strange: no string table
/nix/store/h7jvldrvk3j33d8sz8lz6bgx4iram5rm-julia-0.6.2
```
