From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.pypcap: 1.2.0 -> 1.2.2
Date: Mon, 21 May 2018 18:48:04 +0000
Message-ID: <40882.c390746592@nixpkgs.nixlore.dev>
In-Reply-To: <40882@nixpkgs.nixlore.dev>
References: <40882@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40882#issuecomment-390746592
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40882&attempt_id=c07285c5-886d-4070-b02f-a988eb938c75)

Attempted: python2.pkgs.pypcap, python3.pkgs.pypcap

Partial log (click to expand)
```
writing manifest file 'pypcap.egg-info/SOURCES.txt'
running build_ext
copying build/lib.linux-x86_64-3.6/pcap.cpython-36m-x86_64-linux-gnu.so ->

----------------------------------------------------------------------
Ran 0 tests in 0.000s

OK
/nix/store/6zipad5f38ipcnkhvk4r1x0jv46yhwi1-python2.7-pypcap-1.2.2
/nix/store/1nla70bchlcvsdr8yf2shb5y1fbksv53-python3.6-pypcap-1.2.2
```
