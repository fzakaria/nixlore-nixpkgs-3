From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python36Packages.flask-pymongo: 2.1.0 -> 2.2.0
Date: Fri, 09 Nov 2018 09:59:44 +0000
Message-ID: <50005.c437310096@nixpkgs.nixlore.dev>
In-Reply-To: <50005@nixpkgs.nixlore.dev>
References: <50005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50005#issuecomment-437310096
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50005&attempt_id=abc4b725-dc68-4fb1-94bc-c49e248fdabd)

Attempted: python36Packages.flask-pymongo

Partial log (click to expand)
```
Requirement already satisfied: itsdangerous>=0.24 in /nix/store/f64zbrvrk8ls76n3g5sg0svh468qxggd-python3.6-itsdangerous-0.24/lib/python3.6/site-packages (from Flask>=0.11->Flask-PyMongo==2.2.0) (0.24)
Requirement already satisfied: MarkupSafe>=0.23 in /nix/store/0nv6n2cgvwvb5nzcqgbf4rn06nzc5iw9-python3.6-MarkupSafe-1.0/lib/python3.6/site-packages (from Jinja2>=2.10->Flask>=0.11->Flask-PyMongo==2.2.0) (1.0)
Installing collected packages: Flask-PyMongo
Successfully installed Flask-PyMongo-2.2.0
/private/tmp/nix-build-python3.6-Flask-PyMongo-2.2.0.drv-0/Flask-PyMongo-2.2.0
post-installation fixup
strip is /nix/store/g5r4apl0za012ffs6ladinwa5w0m1l3k-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/zhxkqsk46gmcafrwq732v5crbpcn2ndf-python3.6-Flask-PyMongo-2.2.0/lib
patching script interpreter paths in /nix/store/zhxkqsk46gmcafrwq732v5crbpcn2ndf-python3.6-Flask-PyMongo-2.2.0
/nix/store/zhxkqsk46gmcafrwq732v5crbpcn2ndf-python3.6-Flask-PyMongo-2.2.0
```
