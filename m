From: "Soundtoxin" <Soundtoxin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: qutebrowser will not launch
Date: Wed, 08 Feb 2017 18:42:01 +0000
Message-ID: <22550.c278421989@nixpkgs.nixlore.dev>
In-Reply-To: <22550@nixpkgs.nixlore.dev>
References: <22550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/22550#issuecomment-278421989
X-GitHub-Login: Soundtoxin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

` #! /nix/store/gabjbkwga2dhhp2wzyaxl83r8hjjfc37-bash-4.3-p48/bin/bash -e
export PATH=/nix/store/dahikpiipsk8qgih8y605czmn68vf4k0-python3-3.5.2/bin:/nix/store/dagn6yc6rdk5ccs4z0zmx9qw3g6gcq92-qutebrowser-0.8.2/bin:/nix/store/yfla    6in5zqjgl8z6aba6qrm5zp2g22hy-python3.5-setuptools-26.1.1/bin:/nix/store/qbh1zb3c2p2d7g1lv7m64zi0pz3l3adv-python3.5-PyQt-5.6/bin:/nix/store/5k7il30vgg5wmfa2    8hmy4fn5vvgnpif9-python3.5-sip-4.18.1/bin:/nix/store/lsvgxvg0wsbk90ifaw4k6l5v0fsvnsn8-python3.5-Pygments-2.1.3/bin:/nix/store/mi8vwsx0l4q7bdbqf98cnv2srw39d    m7r-python3.5-docutils-0.12/bin:/nix/store/vvryqybawqdbwfk934nzd6z3d5xf6rxj-python3.5-cssutils-0.9.9/bin${PATH:+:}$PATH
exec -a "$0" /nix/store/dagn6yc6rdk5ccs4z0zmx9qw3g6gcq92-qutebrowser-0.8.2/bin/..qutebrowser-wrapped-wrapped "${extraFlagsArray[@]}" "$@"
`
edit: formatting looks a bit weird so here is the file uploaded with curl also: http://sprunge.us/AHQG

Here you go. Let me know if there is any other info I can give.
