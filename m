From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vim-fireplace: init at 2018-06-01
Date: Wed, 29 Aug 2018 09:27:18 +0000
Message-ID: <45725.c416887591@nixpkgs.nixlore.dev>
In-Reply-To: <45725@nixpkgs.nixlore.dev>
References: <45725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45725#issuecomment-416887591
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45725&attempt_id=41466777-d430-430f-8bad-eea44480edaf)

Attempted: vimPlugins.vim-fireplace

Partial log (click to expand)
```
updateAutotoolsGnuConfigScriptsPhase
configuring
building
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/i456jnp3xbj30rympq6wrs1g3mhwaj19-vimplugin-vim-fireplace-2018-06-01
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/i456jnp3xbj30rympq6wrs1g3mhwaj19-vimplugin-vim-fireplace-2018-06-01
checking for references to /build in /nix/store/i456jnp3xbj30rympq6wrs1g3mhwaj19-vimplugin-vim-fireplace-2018-06-01...
/nix/store/i456jnp3xbj30rympq6wrs1g3mhwaj19-vimplugin-vim-fireplace-2018-06-01
```
