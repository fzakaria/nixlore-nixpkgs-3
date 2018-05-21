From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.pypcap: 1.2.0 -> 1.2.2
Date: Mon, 21 May 2018 18:48:15 +0000
Message-ID: <40882.c390746652@nixpkgs.nixlore.dev>
In-Reply-To: <40882@nixpkgs.nixlore.dev>
References: <40882@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40882#issuecomment-390746652
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40882&attempt_id=df77b241-a14b-407c-bde5-71644e48cb19)

Attempted: python2.pkgs.pypcap, python3.pkgs.pypcap

Partial log (click to expand)
```
writing manifest file 'pypcap.egg-info/SOURCES.txt'
running build_ext
copying build/lib.linux-aarch64-3.6/pcap.cpython-36m-aarch64-linux-gnu.so ->

----------------------------------------------------------------------
Ran 0 tests in 0.000s

OK
/nix/store/fj7w6cvr0z19kznak3ibq4d9sldb0ipq-python2.7-pypcap-1.2.2
/nix/store/w7ynswg215z254v1qgg7mpd57g7ykcr9-python3.6-pypcap-1.2.2
```
