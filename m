From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.macpack: init at 1.0.3
Date: Thu, 12 Apr 2018 07:12:34 +0000
Message-ID: <38807.c380702111@nixpkgs.nixlore.dev>
In-Reply-To: <38807@nixpkgs.nixlore.dev>
References: <38807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38807#issuecomment-380702111
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38807&attempt_id=90b96b34-092f-46fd-b18f-022059ad9d2b)

Attempted: python3.pkgs.macpack

The following builds were skipped because they don't evaluate on aarch64-linux: python2.pkgs.macpack

Partial log (click to expand)
```
writing top-level names to macpack.egg-info/top_level.txt
reading manifest file 'macpack.egg-info/SOURCES.txt'
writing manifest file 'macpack.egg-info/SOURCES.txt'
running build_ext

----------------------------------------------------------------------
Ran 0 tests in 0.000s

OK
/nix/store/wv1f0iqh0bhvdr0vajgl8l5rcbdrnhd6-python3.6-macpack-1.0.3
```
