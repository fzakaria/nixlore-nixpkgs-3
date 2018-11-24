From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pyCA: init at 2.1
Date: Sat, 24 Nov 2018 10:45:00 +0000
Message-ID: <50834.c441358747@nixpkgs.nixlore.dev>
In-Reply-To: <50834@nixpkgs.nixlore.dev>
References: <50834@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50834#issuecomment-441358747
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50834&attempt_id=ae271274-26f3-404b-8e8c-f79cc744cf03)

Attempted: pyCA, pythonPackages.sdnotify, python36Packages.sdnotify

Partial log (click to expand)
```
    handler.run(self.server.get_app())
  File "/nix/store/p3ny0nvps8pn3wj7g38kk2bk3876bnf7-python3-3.7.1/lib/python3.7/wsgiref/handlers.py", line 144, in run
    self.close()
  File "/nix/store/p3ny0nvps8pn3wj7g38kk2bk3876bnf7-python3-3.7.1/lib/python3.7/wsgiref/simple_server.py", line 35, in close
    self.status.split(' ',1)[0], self.bytes_sent
AttributeError: 'NoneType' object has no attribute 'split'
part1part2
builder for '/nix/store/02j0afj41l7nn4d3fgilqklskwwz7lgj-python3.7-pycurl-7.43.0.2.drv' failed with exit code 1
cannot build derivation '/nix/store/pg9iazskc8gas07pa6wd5vx9p5p2b2ar-pyca-2.1.drv': 1 dependencies couldn't be built
error: build of '/nix/store/pg9iazskc8gas07pa6wd5vx9p5p2b2ar-pyca-2.1.drv' failed
```
