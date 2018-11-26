From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] paperless: add package and service
Date: Mon, 26 Nov 2018 16:36:44 +0000
Message-ID: <44086.c441706832@nixpkgs.nixlore.dev>
In-Reply-To: <44086@nixpkgs.nixlore.dev>
References: <44086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44086#issuecomment-441706832
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44086&attempt_id=7e92b20d-89ec-4d6a-8f49-a43194a4c539)

Attempted: paperless

Partial log (click to expand)
```
Couldn't find index page for 'mock' (maybe misspelled?)
Scanning index of all packages (this may take a while)
Reading https://pypi.org/simple/
Download error on https://pypi.org/simple/: [Errno -2] Name or service not known -- Some packages may not be found!
No local packages or working download links found for mock
error: Could not find suitable distribution for Requirement.parse('mock')
builder for '/nix/store/xf0px8saq1vs6vj2r4hrlmqcm2bk4kaa-python3.6-filemagic-1.6.drv' failed with exit code 1
cannot build derivation '/nix/store/ryga3y4zv58brbnyr4sqfsp84yjw7zdd-python3-3.6.7-env.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/g5qi0smwz5jspybngpp56ai31j2mwmxf-paperless-2.6.0-pre.drv': 1 dependencies couldn't be built
error: build of '/nix/store/g5qi0smwz5jspybngpp56ai31j2mwmxf-paperless-2.6.0-pre.drv' failed
```
