From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.pythondaemon: rename to pythonPackages.python-daemon
Date: Fri, 05 Oct 2018 01:57:57 +0000
Message-ID: <47897.c427223225@nixpkgs.nixlore.dev>
In-Reply-To: <47897@nixpkgs.nixlore.dev>
References: <47897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47897#issuecomment-427223225
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47897&attempt_id=f46ec9b7-85ee-48e0-aafc-46a3d9a93b26)

Attempted: pythonPackages.python-daemon, pythonPackages.pythondaemon

Partial log (click to expand)
```
trace: DEPRECATED: pythondaemon has been renamed to python-daemon
these paths will be fetched (0.03 MiB download, 0.18 MiB unpacked):
  /nix/store/bc4lr49nw788g83zmnbma99iiz6rqv6z-python2.7-python-daemon-2.2.0
  /nix/store/iyjw573c6s4cxnd9g9fy62a1g2ymnqhq-python2.7-lockfile-0.12.2
copying path '/nix/store/iyjw573c6s4cxnd9g9fy62a1g2ymnqhq-python2.7-lockfile-0.12.2' from 'https://cache.nixos.org'...
copying path '/nix/store/bc4lr49nw788g83zmnbma99iiz6rqv6z-python2.7-python-daemon-2.2.0' from 'https://cache.nixos.org'...
/nix/store/bc4lr49nw788g83zmnbma99iiz6rqv6z-python2.7-python-daemon-2.2.0
/nix/store/bc4lr49nw788g83zmnbma99iiz6rqv6z-python2.7-python-daemon-2.2.0
```
