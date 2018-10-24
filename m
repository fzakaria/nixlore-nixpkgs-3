From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python36Packages.flask_oauthlib: 0.9.3 -> 0.9.5
Date: Wed, 24 Oct 2018 16:11:44 +0000
Message-ID: <49037.c432723176@nixpkgs.nixlore.dev>
In-Reply-To: <49037@nixpkgs.nixlore.dev>
References: <49037@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49037#issuecomment-432723176
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49037&attempt_id=30b98300-c36b-4f3f-bf6f-fec8b7908838)

Attempted: python36Packages.flask_oauthlib

Partial log (click to expand)
```
Requirement already satisfied: urllib3<1.24,>=1.21.1 in /nix/store/3i735znivwmy0lbrv6rb6wdrchavi4ss-python3.6-urllib3-1.23/lib/python3.6/site-packages (from requests>=2.0.0->requests-oauthlib>=0.6.2->Flask-OAuthlib==0.9.5) (1.23)
Requirement already satisfied: MarkupSafe>=0.23 in /nix/store/0nv6n2cgvwvb5nzcqgbf4rn06nzc5iw9-python3.6-MarkupSafe-1.0/lib/python3.6/site-packages (from Jinja2>=2.10->Flask->Flask-OAuthlib==0.9.5) (1.0)
Installing collected packages: Flask-OAuthlib
Successfully installed Flask-OAuthlib-0.9.5
/private/tmp/nix-build-python3.6-Flask-OAuthlib-0.9.5.drv-0/source
post-installation fixup
strip is /nix/store/g5r4apl0za012ffs6ladinwa5w0m1l3k-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/2y5w8idmpjqnn73a5dxqxwmb6r81d4js-python3.6-Flask-OAuthlib-0.9.5/lib
patching script interpreter paths in /nix/store/2y5w8idmpjqnn73a5dxqxwmb6r81d4js-python3.6-Flask-OAuthlib-0.9.5
/nix/store/2y5w8idmpjqnn73a5dxqxwmb6r81d4js-python3.6-Flask-OAuthlib-0.9.5
```
