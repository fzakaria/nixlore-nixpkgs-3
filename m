From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] vimPlugins: use https instead of git:// as source
Date: Sun, 08 Apr 2018 21:42:05 +0000
Message-ID: <38620.c379585059@nixpkgs.nixlore.dev>
In-Reply-To: <38620@nixpkgs.nixlore.dev>
References: <38620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38620#issuecomment-379585059
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38620&attempt_id=ba294e77-232c-4285-b485-b2afa114a07d)

Attempted: vimPlugins.cpsm, vimPlugins.matchit-zip

Partial log (click to expand)
```
configuring
building
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/3jmis53hrimmyw45w79h5fyf3al2hg18-vimplugin-matchit-zip-2010-10-17
strip is /nix/store/fzcs0fn6bb04m82frhlb78nc03ny3w55-binutils-2.28.1/bin/strip
patching script interpreter paths in /nix/store/3jmis53hrimmyw45w79h5fyf3al2hg18-vimplugin-matchit-zip-2010-10-17
checking for references to /build in /nix/store/3jmis53hrimmyw45w79h5fyf3al2hg18-vimplugin-matchit-zip-2010-10-17...
/nix/store/01ilyj0v4v1d38m8vbqg4wn2ywanh1yi-vimplugin-cpsm-2018-02-01
/nix/store/3jmis53hrimmyw45w79h5fyf3al2hg18-vimplugin-matchit-zip-2010-10-17
```
