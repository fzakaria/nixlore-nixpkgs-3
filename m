From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pyCA: init at 2.1
Date: Tue, 20 Nov 2018 13:52:06 +0000
Message-ID: <50834.c440280323@nixpkgs.nixlore.dev>
In-Reply-To: <50834@nixpkgs.nixlore.dev>
References: <50834@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50834#issuecomment-440280323
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50834&attempt_id=a47ad704-ef99-478a-95b2-4aa4c56b7485)

Attempted: pyCA

Partial log (click to expand)
```
  File "/nix/store/p3ny0nvps8pn3wj7g38kk2bk3876bnf7-python3-3.7.1/lib/python3.7/wsgiref/handlers.py", line 144, in run
    self.close()
  File "/nix/store/p3ny0nvps8pn3wj7g38kk2bk3876bnf7-python3-3.7.1/lib/python3.7/wsgiref/simple_server.py", line 35, in close
    self.status.split(' ',1)[0], self.bytes_sent
AttributeError: 'NoneType' object has no attribute 'split'
----------------------------------------
part1part2
builder for '/nix/store/a7gz258819wqi46n6r7kzs09dlgsy6im-python3.7-pycurl-7.43.0.2.drv' failed with exit code 1
cannot build derivation '/nix/store/cn0qki9qd8f8lffpan3h90n8krxsfk32-pyCA-2.1.drv': 1 dependencies couldn't be built
error: build of '/nix/store/cn0qki9qd8f8lffpan3h90n8krxsfk32-pyCA-2.1.drv' failed
```
