From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.pythondaemon: rename to pythonPackages.python-daemon
Date: Fri, 05 Oct 2018 01:55:32 +0000
Message-ID: <47897.c427222884@nixpkgs.nixlore.dev>
In-Reply-To: <47897@nixpkgs.nixlore.dev>
References: <47897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47897#issuecomment-427222884
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47897&attempt_id=f11fba16-5cc8-44c3-a5b4-52c46666327d)

Attempted: pythonPackages.python-daemon, pythonPackages.pythondaemon

Partial log (click to expand)
```
trace: DEPRECATED: pythondaemon has been renamed to python-daemon
these paths will be fetched (0.03 MiB download, 0.18 MiB unpacked):
  /nix/store/764c2zdblmi4imf77l2wknxx92mv41mn-python2.7-python-daemon-2.2.0
  /nix/store/cvfaw2vckl4yl8ifdiqxz4z2p4ykj1yi-python2.7-lockfile-0.12.2
copying path '/nix/store/cvfaw2vckl4yl8ifdiqxz4z2p4ykj1yi-python2.7-lockfile-0.12.2' from 'https://cache.nixos.org'...
copying path '/nix/store/764c2zdblmi4imf77l2wknxx92mv41mn-python2.7-python-daemon-2.2.0' from 'https://cache.nixos.org'...
/nix/store/764c2zdblmi4imf77l2wknxx92mv41mn-python2.7-python-daemon-2.2.0
/nix/store/764c2zdblmi4imf77l2wknxx92mv41mn-python2.7-python-daemon-2.2.0
```
