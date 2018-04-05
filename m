From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] psc-package: 0.3.2-pre -> 0.3.2
Date: Thu, 05 Apr 2018 20:18:16 +0000
Message-ID: <38484.c379063389@nixpkgs.nixlore.dev>
In-Reply-To: <38484@nixpkgs.nixlore.dev>
References: <38484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38484#issuecomment-379063389
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38484&attempt_id=42a101cf-af0d-4e57-87db-45b646747b49)

Attempted: psc-package

Partial log (click to expand)
```
warning: unable to download 'http://cache1/zd2yq60jbs0c5x40vys0xnmi5xvlcvb1.narinfo': Couldn't resolve host name (6); retrying in 342 ms
warning: unable to download 'http://cache1/zd2yq60jbs0c5x40vys0xnmi5xvlcvb1.narinfo': Couldn't resolve host name (6); retrying in 549 ms
warning: unable to download 'http://cache1/zd2yq60jbs0c5x40vys0xnmi5xvlcvb1.narinfo': Couldn't resolve host name (6); retrying in 1349 ms
warning: unable to download 'http://cache1/zd2yq60jbs0c5x40vys0xnmi5xvlcvb1.narinfo': Couldn't resolve host name (6); retrying in 2285 ms
warning: unable to download 'http://cache1/zd2yq60jbs0c5x40vys0xnmi5xvlcvb1.narinfo': Couldn't resolve host name (6); retrying in 5100 ms
warning: unable to download 'http://cache1/zd2yq60jbs0c5x40vys0xnmi5xvlcvb1.narinfo': Couldn't resolve host name (6); retrying in 9030 ms
warning: unable to download 'http://cache1/zd2yq60jbs0c5x40vys0xnmi5xvlcvb1.narinfo': Couldn't resolve host name (6); retrying in 17482 ms
[31;1merror:[0m unable to download 'http://cache1/zd2yq60jbs0c5x40vys0xnmi5xvlcvb1.narinfo': Couldn't resolve host name (6)
```
