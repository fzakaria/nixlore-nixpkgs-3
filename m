From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python36Packages.powerline: 2.6 -> 2.7
Date: Wed, 24 Oct 2018 11:43:48 +0000
Message-ID: <48996.c432622524@nixpkgs.nixlore.dev>
In-Reply-To: <48996@nixpkgs.nixlore.dev>
References: <48996@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48996#issuecomment-432622524
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48996&attempt_id=a80797e7-0098-4094-920a-9b4eb625e12a)

Attempted: python36Packages.powerline

Partial log (click to expand)
```
stripping (with command strip and flags -S) in /nix/store/19cszv2j88yvw07s4g2gr9gynsg25q54-python3.6-powerline-2.7/lib  /nix/store/19cszv2j88yvw07s4g2gr9gynsg25q54-python3.6-powerline-2.7/bin
patching script interpreter paths in /nix/store/19cszv2j88yvw07s4g2gr9gynsg25q54-python3.6-powerline-2.7
/nix/store/19cszv2j88yvw07s4g2gr9gynsg25q54-python3.6-powerline-2.7/lib/python3.6/site-packages/powerline/bindings/awesome/powerline-awesome.py: interpreter directive changed from "/usr/bin/env python" to "/nix/store/0mha803yql9q7b6h93m8940z3sjbhiy8-python3-3.6.6/bin/python"
/nix/store/19cszv2j88yvw07s4g2gr9gynsg25q54-python3.6-powerline-2.7/lib/python3.6/site-packages/powerline/bindings/bar/powerline-bar.py: interpreter directive changed from "/usr/bin/env python" to "/nix/store/0mha803yql9q7b6h93m8940z3sjbhiy8-python3-3.6.6/bin/python"
/nix/store/19cszv2j88yvw07s4g2gr9gynsg25q54-python3.6-powerline-2.7/lib/python3.6/site-packages/powerline/bindings/i3/powerline-i3.py: interpreter directive changed from "/usr/bin/env python" to "/nix/store/0mha803yql9q7b6h93m8940z3sjbhiy8-python3-3.6.6/bin/python"
/nix/store/19cszv2j88yvw07s4g2gr9gynsg25q54-python3.6-powerline-2.7/lib/python3.6/site-packages/powerline/bindings/lemonbar/powerline-lemonbar.py: interpreter directive changed from "/usr/bin/env python" to "/nix/store/0mha803yql9q7b6h93m8940z3sjbhiy8-python3-3.6.6/bin/python"
wrapping `/nix/store/19cszv2j88yvw07s4g2gr9gynsg25q54-python3.6-powerline-2.7/bin/powerline-config'...
wrapping `/nix/store/19cszv2j88yvw07s4g2gr9gynsg25q54-python3.6-powerline-2.7/bin/powerline-daemon'...
wrapping `/nix/store/19cszv2j88yvw07s4g2gr9gynsg25q54-python3.6-powerline-2.7/bin/powerline-lint'...
wrapping `/nix/store/19cszv2j88yvw07s4g2gr9gynsg25q54-python3.6-powerline-2.7/bin/powerline-render'...
```
