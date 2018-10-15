From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.pythondaemon: rename to pythonPackages.python-daemon
Date: Mon, 15 Oct 2018 02:19:53 +0000
Message-ID: <47897.c429688592@nixpkgs.nixlore.dev>
In-Reply-To: <47897@nixpkgs.nixlore.dev>
References: <47897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47897#issuecomment-429688592
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47897&attempt_id=05cfbd0f-0d8d-4d36-bbf7-b9ca833b1c41)

Attempted: python2Packages.python-daemon, python3Packages.python-daemon, luigi, pythonPackages.libagent

Partial log (click to expand)
```
copying path '/nix/store/z1y6j08ip7f2bc4cas2v3g873f2jkisn-python3.6-tornado-4.5.3' from 'https://nix-cache.s3.amazonaws.com'...
copying path '/nix/store/0ipim1a49minsrilja1srd1x6jqxbpi2-tk-8.6.6' from 'https://nix-cache.s3.amazonaws.com'...
copying path '/nix/store/i0m603iz7lpa5wwy7ry3k9jqc3asy09i-luigi-2.7.9' from 'https://nix-cache.s3.amazonaws.com'...
copying path '/nix/store/zrkbg61wj2p4d5l848b7q4qxg4pq6q0x-python2.7-tkinter-2.7.15' from 'https://nix-cache.s3.amazonaws.com'...
copying path '/nix/store/pgdndlj8b0lzsfw9g16sdvnc2b2yr688-python2.7-PyMsgBox-1.0.6' from 'https://nix-cache.s3.amazonaws.com'...
copying path '/nix/store/8w57hjnxgwwi2dz2lys4h9vlxmcl1fhw-python2.7-libagent-0.12.0' from 'https://nix-cache.s3.amazonaws.com'...
/nix/store/zlg6aymfndlxvlb8xf5yxpr6fj5nkalp-python2.7-python-daemon-2.2.0
/nix/store/ii13nm0g8294wnmhi35c8nv5y5ls2pi7-python3.6-python-daemon-2.2.0
/nix/store/i0m603iz7lpa5wwy7ry3k9jqc3asy09i-luigi-2.7.9
/nix/store/8w57hjnxgwwi2dz2lys4h9vlxmcl1fhw-python2.7-libagent-0.12.0
```
