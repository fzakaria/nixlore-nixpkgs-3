From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.pypcap: 1.2.0 -> 1.2.2
Date: Mon, 21 May 2018 18:54:32 +0000
Message-ID: <40882.c390748408@nixpkgs.nixlore.dev>
In-Reply-To: <40882@nixpkgs.nixlore.dev>
References: <40882@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40882#issuecomment-390748408
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40882&attempt_id=5ac02aa0-5ec7-4c8d-bf1e-6ce86744edaa)

Attempted: python2.pkgs.pypcap, python3.pkgs.pypcap

Partial log (click to expand)
```
writing manifest file 'pypcap.egg-info/SOURCES.txt'
running build_ext
copying build/lib.macosx-10.10-x86_64-2.7/pcap.so ->

----------------------------------------------------------------------
Ran 0 tests in 0.000s

OK
/nix/store/yg6g0sfsgl4vbhvnc9b2q0rnhmzs2fj8-python2.7-pypcap-1.2.2
/nix/store/sh0f6r3zmn64gp227ng8aiql6aixdq0c-python3.6-pypcap-1.2.2
```
