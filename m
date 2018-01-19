From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] deadpixi-sam: fix on Darwin, bump
Date: Fri, 19 Jan 2018 05:38:47 +0000
Message-ID: <34035.r90015988@nixpkgs.nixlore.dev>
In-Reply-To: <34035@nixpkgs.nixlore.dev>
References: <34035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34035#pullrequestreview-90015988
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success for system: x86_64-darwin

```
ln -sf "/nix/store/ak8m9b2qgxp2ndis4jj6gswcx1xcm93q-deadpixi-sam-unstable-2017-10-27/share/man//man1/sam.1" "/nix/store/ak8m9b2qgxp2ndis4jj6gswcx1xcm93q-deadpixi-sam-unstable-2017-10-27/share/man//man1/sam.save.1"
mkdir -p "/nix/store/ak8m9b2qgxp2ndis4jj6gswcx1xcm93q-deadpixi-sam-unstable-2017-10-27/share/man//man5"
cp samrc.5 "/nix/store/ak8m9b2qgxp2ndis4jj6gswcx1xcm93q-deadpixi-sam-unstable-2017-10-27/share/man//man5"
make[1]: Leaving directory '/private/tmp/nix-build-deadpixi-sam-unstable-2017-10-27.drv-0/source/doc'
post-installation fixup
gzipping man pages under /nix/store/ak8m9b2qgxp2ndis4jj6gswcx1xcm93q-deadpixi-sam-unstable-2017-10-27/share/man/
strip is /nix/store/i1zz228nl3bljcbb83fq0rq7lr7nvv4y-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/ak8m9b2qgxp2ndis4jj6gswcx1xcm93q-deadpixi-sam-unstable-2017-10-27/bin
patching script interpreter paths in /nix/store/ak8m9b2qgxp2ndis4jj6gswcx1xcm93q-deadpixi-sam-unstable-2017-10-27
/nix/store/ak8m9b2qgxp2ndis4jj6gswcx1xcm93q-deadpixi-sam-unstable-2017-10-27
```
