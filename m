From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] salt: fix darwin build by specifying dependency on tornado 4
Date: Sat, 15 Sep 2018 10:35:42 +0000
Message-ID: <46687.c421550495@nixpkgs.nixlore.dev>
In-Reply-To: <46687@nixpkgs.nixlore.dev>
References: <46687@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46687#issuecomment-421550495
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46687&attempt_id=6af383c3-c615-4e82-8b5d-878fadf13e86)

Attempted: python36Packages.tornado_4, python27Packages.tornado_4, salt

Partial log (click to expand)
```
wrapping `/nix/store/3vgm6fgif5rnw58f2p0wbpkx7nj3qd1z-salt-2018.3.2/bin/salt-call'...
wrapping `/nix/store/3vgm6fgif5rnw58f2p0wbpkx7nj3qd1z-salt-2018.3.2/bin/salt-key'...
wrapping `/nix/store/3vgm6fgif5rnw58f2p0wbpkx7nj3qd1z-salt-2018.3.2/bin/salt'...
wrapping `/nix/store/3vgm6fgif5rnw58f2p0wbpkx7nj3qd1z-salt-2018.3.2/bin/salt-minion'...
wrapping `/nix/store/3vgm6fgif5rnw58f2p0wbpkx7nj3qd1z-salt-2018.3.2/bin/salt-cloud'...
wrapping `/nix/store/3vgm6fgif5rnw58f2p0wbpkx7nj3qd1z-salt-2018.3.2/bin/salt-run'...
wrapping `/nix/store/3vgm6fgif5rnw58f2p0wbpkx7nj3qd1z-salt-2018.3.2/bin/salt-proxy'...
/nix/store/q7s3kyks69dmsj3ib0hyhc171g43db2w-python3.6-tornado-4.5.3
/nix/store/nxsbmpwr0ay8l0dqj1misry14jixamh2-python2.7-tornado-4.5.3
/nix/store/3vgm6fgif5rnw58f2p0wbpkx7nj3qd1z-salt-2018.3.2
```
