From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.gist-vim: gist-vim depends on WebApi
Date: Wed, 07 Nov 2018 20:00:53 +0000
Message-ID: <49881.c436757943@nixpkgs.nixlore.dev>
In-Reply-To: <49881@nixpkgs.nixlore.dev>
References: <49881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49881#issuecomment-436757943
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49881&attempt_id=0875c6f1-2264-4d51-a1aa-205ab7ed0f33)

Attempted: vimPlugins.gist-vim

Partial log (click to expand)
```
updateAutotoolsGnuConfigScriptsPhase
configuring
building
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/miib3yh802mkvdxqxg24sgd90yrvbdk1-vimplugin-gist-vim-2016-10-10
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/miib3yh802mkvdxqxg24sgd90yrvbdk1-vimplugin-gist-vim-2016-10-10
checking for references to /build in /nix/store/miib3yh802mkvdxqxg24sgd90yrvbdk1-vimplugin-gist-vim-2016-10-10...
/nix/store/miib3yh802mkvdxqxg24sgd90yrvbdk1-vimplugin-gist-vim-2016-10-10
```
