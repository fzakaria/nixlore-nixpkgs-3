From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python36Packages.powerline: 2.6 -> 2.7
Date: Wed, 24 Oct 2018 11:43:32 +0000
Message-ID: <48996.c432622442@nixpkgs.nixlore.dev>
In-Reply-To: <48996@nixpkgs.nixlore.dev>
References: <48996@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48996#issuecomment-432622442
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48996&attempt_id=360d8639-1cbd-4ad6-a509-a8092255015c)

Attempted: python36Packages.powerline

Partial log (click to expand)
```
patching script interpreter paths in /nix/store/dgzaa6pb2w3bn4wlfiy22p5q2nb1561n-python3.6-powerline-2.7
/nix/store/dgzaa6pb2w3bn4wlfiy22p5q2nb1561n-python3.6-powerline-2.7/lib/python3.6/site-packages/powerline/bindings/awesome/powerline-awesome.py: interpreter directive changed from "/usr/bin/env python" to "/nix/store/16wqq9ihrkdim3x8xs1lkxa3f4l3p3ir-python3-3.6.6/bin/python"
/nix/store/dgzaa6pb2w3bn4wlfiy22p5q2nb1561n-python3.6-powerline-2.7/lib/python3.6/site-packages/powerline/bindings/bar/powerline-bar.py: interpreter directive changed from "/usr/bin/env python" to "/nix/store/16wqq9ihrkdim3x8xs1lkxa3f4l3p3ir-python3-3.6.6/bin/python"
/nix/store/dgzaa6pb2w3bn4wlfiy22p5q2nb1561n-python3.6-powerline-2.7/lib/python3.6/site-packages/powerline/bindings/i3/powerline-i3.py: interpreter directive changed from "/usr/bin/env python" to "/nix/store/16wqq9ihrkdim3x8xs1lkxa3f4l3p3ir-python3-3.6.6/bin/python"
/nix/store/dgzaa6pb2w3bn4wlfiy22p5q2nb1561n-python3.6-powerline-2.7/lib/python3.6/site-packages/powerline/bindings/lemonbar/powerline-lemonbar.py: interpreter directive changed from "/usr/bin/env python" to "/nix/store/16wqq9ihrkdim3x8xs1lkxa3f4l3p3ir-python3-3.6.6/bin/python"
checking for references to /build in /nix/store/dgzaa6pb2w3bn4wlfiy22p5q2nb1561n-python3.6-powerline-2.7...
wrapping `/nix/store/dgzaa6pb2w3bn4wlfiy22p5q2nb1561n-python3.6-powerline-2.7/bin/powerline-config'...
wrapping `/nix/store/dgzaa6pb2w3bn4wlfiy22p5q2nb1561n-python3.6-powerline-2.7/bin/powerline-daemon'...
wrapping `/nix/store/dgzaa6pb2w3bn4wlfiy22p5q2nb1561n-python3.6-powerline-2.7/bin/powerline-lint'...
wrapping `/nix/store/dgzaa6pb2w3bn4wlfiy22p5q2nb1561n-python3.6-powerline-2.7/bin/powerline-render'...
```
