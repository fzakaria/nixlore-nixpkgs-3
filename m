From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] darwin: don't include cf-private in framework dependencies
Date: Mon, 05 Nov 2018 19:45:22 +0000
Message-ID: <49768.c436009840@nixpkgs.nixlore.dev>
In-Reply-To: <49768@nixpkgs.nixlore.dev>
References: <49768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49768#issuecomment-436009840
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49768&attempt_id=672fceb9-e6bd-48db-9a8b-55b3066ca42c)

Attempted: SDL, SDL2, atomicparsley, pinentry_mac, vim

Partial log (click to expand)
```
basename: invalid option -- 'w'
Try 'basename --help' for more information.
/nix/store/31h560p5ia8wv2lkp026lar8mpkdbm21-vim-8.1.0490/share/vim/vim81/tools/ref: interpreter directive changed from "/bin/sh" to "/nix/store/n9hba031gjky8hpjgx9fnlaxhidyzxbz-bash-4.4-p23/bin/sh"
/nix/store/31h560p5ia8wv2lkp026lar8mpkdbm21-vim-8.1.0490/share/vim/vim81/tools/vimm: interpreter directive changed from "/bin/sh" to "/nix/store/n9hba031gjky8hpjgx9fnlaxhidyzxbz-bash-4.4-p23/bin/sh"
/nix/store/31h560p5ia8wv2lkp026lar8mpkdbm21-vim-8.1.0490/share/vim/vim81/tools/vimspell.sh: interpreter directive changed from "/bin/sh" to "/nix/store/n9hba031gjky8hpjgx9fnlaxhidyzxbz-bash-4.4-p23/bin/sh"
/nix/store/8fyy3q8w783n63k8q2kxs5hb73p3lzyn-SDL-1.2.15
/nix/store/qr49x1mndr48qayr6j9x9wm7l082qwg2-SDL2-2.0.8
/nix/store/n3vmdnxpla19ljl7h33g13hvnlqwqlww-atomicparsley-0.9.6
/nix/store/2ip8n4f0r8rxaylq0ca4z21l7dlml948-pinentry-mac-0.9.4
/nix/store/31h560p5ia8wv2lkp026lar8mpkdbm21-vim-8.1.0490
```
