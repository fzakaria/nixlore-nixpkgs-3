From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] luigi: init at 2.7.9
Date: Tue, 09 Oct 2018 20:38:21 +0000
Message-ID: <47893.c428342738@nixpkgs.nixlore.dev>
In-Reply-To: <47893@nixpkgs.nixlore.dev>
References: <47893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47893#issuecomment-428342738
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47893&attempt_id=e5f45826-01fa-4fda-8dd3-9e3c425a987f)

Attempted: luigi

Partial log (click to expand)
```
installing
/build/luigi-2.7.9/dist /build/luigi-2.7.9
Processing ./luigi-2.7.9-py2-none-any.whl
Requirement already satisfied: python-daemon in /nix/store/764c2zdblmi4imf77l2wknxx92mv41mn-python2.7-python-daemon-2.2.0/lib/python2.7/site-packages (from luigi==2.7.9) (2.2.0)
Requirement already satisfied: tornado<5,>=4.0 in /nix/store/8ilqkn97r01q1xxzrr86bl14yhlj979g-python2.7-tornado-4.5.3/lib/python2.7/site-packages (from luigi==2.7.9) (4.5.3)
Collecting enum34>1.1.0 (from luigi==2.7.9)
  Could not find a version that satisfies the requirement enum34>1.1.0 (from luigi==2.7.9) (from versions: )
No matching distribution found for enum34>1.1.0 (from luigi==2.7.9)
builder for '/nix/store/nw0pwdy58p6w89wjz7imx9anf7rbl5py-luigi-2.7.9.drv' failed with exit code 1
error: build of '/nix/store/nw0pwdy58p6w89wjz7imx9anf7rbl5py-luigi-2.7.9.drv' failed
```
