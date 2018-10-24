From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python36Packages.powerline: 2.6 -> 2.7
Date: Wed, 24 Oct 2018 11:43:33 +0000
Message-ID: <48996.c432622452@nixpkgs.nixlore.dev>
In-Reply-To: <48996@nixpkgs.nixlore.dev>
References: <48996@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48996#issuecomment-432622452
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48996&attempt_id=ae60df6a-1723-4404-a967-829ccf020f3e)

Attempted: python36Packages.powerline

Partial log (click to expand)
```
patching script interpreter paths in /nix/store/js8cb2x5iybrys7y78yhnyq5nfm82smk-python3.6-powerline-2.7
/nix/store/js8cb2x5iybrys7y78yhnyq5nfm82smk-python3.6-powerline-2.7/lib/python3.6/site-packages/powerline/bindings/bar/powerline-bar.py: interpreter directive changed from "/usr/bin/env python" to "/nix/store/bwfygfcdvis9wd1c1v51xwnwhw1hx0a0-python3-3.6.6/bin/python"
/nix/store/js8cb2x5iybrys7y78yhnyq5nfm82smk-python3.6-powerline-2.7/lib/python3.6/site-packages/powerline/bindings/lemonbar/powerline-lemonbar.py: interpreter directive changed from "/usr/bin/env python" to "/nix/store/bwfygfcdvis9wd1c1v51xwnwhw1hx0a0-python3-3.6.6/bin/python"
/nix/store/js8cb2x5iybrys7y78yhnyq5nfm82smk-python3.6-powerline-2.7/lib/python3.6/site-packages/powerline/bindings/i3/powerline-i3.py: interpreter directive changed from "/usr/bin/env python" to "/nix/store/bwfygfcdvis9wd1c1v51xwnwhw1hx0a0-python3-3.6.6/bin/python"
/nix/store/js8cb2x5iybrys7y78yhnyq5nfm82smk-python3.6-powerline-2.7/lib/python3.6/site-packages/powerline/bindings/awesome/powerline-awesome.py: interpreter directive changed from "/usr/bin/env python" to "/nix/store/bwfygfcdvis9wd1c1v51xwnwhw1hx0a0-python3-3.6.6/bin/python"
checking for references to /build in /nix/store/js8cb2x5iybrys7y78yhnyq5nfm82smk-python3.6-powerline-2.7...
wrapping `/nix/store/js8cb2x5iybrys7y78yhnyq5nfm82smk-python3.6-powerline-2.7/bin/powerline-daemon'...
wrapping `/nix/store/js8cb2x5iybrys7y78yhnyq5nfm82smk-python3.6-powerline-2.7/bin/powerline-render'...
wrapping `/nix/store/js8cb2x5iybrys7y78yhnyq5nfm82smk-python3.6-powerline-2.7/bin/powerline-config'...
wrapping `/nix/store/js8cb2x5iybrys7y78yhnyq5nfm82smk-python3.6-powerline-2.7/bin/powerline-lint'...
```
