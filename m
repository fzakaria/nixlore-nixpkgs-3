From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] cataclysm-dda{,-git}: build on Darwin
Date: Mon, 22 Jan 2018 20:08:19 +0000
Message-ID: <34107.r90609100@nixpkgs.nixlore.dev>
In-Reply-To: <34107@nixpkgs.nixlore.dev>
References: <34107@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34107#pullrequestreview-90609100
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure for system: x86_64-linux

```
                   LICENSE.txt -t /nix/store/cp2a3iqxzzing6mbb0lbpr94jjgp7hcg-cataclysm-dda-git-2017-12-09/share/cataclysm-dda/
mkdir -p /nix/store/cp2a3iqxzzing6mbb0lbpr94jjgp7hcg-cataclysm-dda-git-2017-12-09/share/locale
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/cp2a3iqxzzing6mbb0lbpr94jjgp7hcg-cataclysm-dda-git-2017-12-09
shrinking /nix/store/cp2a3iqxzzing6mbb0lbpr94jjgp7hcg-cataclysm-dda-git-2017-12-09/bin/.cataclysm-tiles-wrapped
strip is /nix/store/mdyy001q67hiks0g24ra53z7ckm4jfr4-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/cp2a3iqxzzing6mbb0lbpr94jjgp7hcg-cataclysm-dda-git-2017-12-09/bin 
patching script interpreter paths in /nix/store/cp2a3iqxzzing6mbb0lbpr94jjgp7hcg-cataclysm-dda-git-2017-12-09
checking for references to /tmp/nix-build-cataclysm-dda-git-2017-12-09.drv-0 in /nix/store/cp2a3iqxzzing6mbb0lbpr94jjgp7hcg-cataclysm-dda-git-2017-12-09...
error: build of ‘/nix/store/grj2iw3gy03y4dkjfvsii46jazkc5saw-cataclysm-dda-0.C.drv’ failed
```
