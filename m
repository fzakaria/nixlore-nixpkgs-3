From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] vimPlugins: use https instead of git:// as source
Date: Sun, 08 Apr 2018 21:43:53 +0000
Message-ID: <38620.c379585176@nixpkgs.nixlore.dev>
In-Reply-To: <38620@nixpkgs.nixlore.dev>
References: <38620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38620#issuecomment-379585176
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38620&attempt_id=399fe598-70bf-4e62-abb3-5d9dec05df2e)

Attempted: vimPlugins.cpsm, vimPlugins.matchit-zip

Partial log (click to expand)
```
strip is /nix/store/3zq400fri5dv7d30lpxlqm2v9y1iis6j-binutils-2.28.1/bin/strip
patching script interpreter paths in /nix/store/w31dqrza7aya10r3jkrj56g1jxjs5092-vimplugin-cpsm-2018-02-01
checking for references to /build in /nix/store/w31dqrza7aya10r3jkrj56g1jxjs5092-vimplugin-cpsm-2018-02-01...
wrong ELF type
wrong ELF type
wrong ELF type
wrong ELF type
wrong ELF type
/nix/store/w31dqrza7aya10r3jkrj56g1jxjs5092-vimplugin-cpsm-2018-02-01
/nix/store/vax4361ndw8imx91xdb53xbmqddfmfic-vimplugin-matchit-zip-2010-10-17
```
