From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] xapian: 1.4.5 -> 1.4.7
Date: Mon, 30 Jul 2018 20:35:07 +0000
Message-ID: <42940.c409000955@nixpkgs.nixlore.dev>
In-Reply-To: <42940@nixpkgs.nixlore.dev>
References: <42940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42940#issuecomment-409000955
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42940&attempt_id=8f723653-5511-48c4-90cc-55f7164ff3d8)

Attempted: xapian, notmuch, mu, recoll

Partial log (click to expand)
```
/nix/store/rld75xrs3n42sys61skvk5azjy1hz13w-recoll-1.23.7/share/recoll/filters/xlsxmltocsv.py: interpreter directive changed from "/usr/bin/env python2" to "/nix/store/7sbvn0wgv7hsnxpss1jba723kx5nz6d4-python-2.7.15/bin/python2"
/nix/store/rld75xrs3n42sys61skvk5azjy1hz13w-recoll-1.23.7/share/recoll/filters/rclzip: interpreter directive changed from "/usr/bin/env python2" to "/nix/store/7sbvn0wgv7hsnxpss1jba723kx5nz6d4-python-2.7.15/bin/python2"
/nix/store/rld75xrs3n42sys61skvk5azjy1hz13w-recoll-1.23.7/share/recoll/filters/rclfb2: interpreter directive changed from "/bin/sh" to "/nix/store/dkh7l9a4sx7zqh8riqbj3z21sz25p8xy-bash-4.4-p23/bin/sh"
/nix/store/rld75xrs3n42sys61skvk5azjy1hz13w-recoll-1.23.7/share/recoll/filters/rclabw: interpreter directive changed from "/bin/sh" to "/nix/store/dkh7l9a4sx7zqh8riqbj3z21sz25p8xy-bash-4.4-p23/bin/sh"
/nix/store/rld75xrs3n42sys61skvk5azjy1hz13w-recoll-1.23.7/share/recoll/filters/rcl7z: interpreter directive changed from "/usr/bin/env python2" to "/nix/store/7sbvn0wgv7hsnxpss1jba723kx5nz6d4-python-2.7.15/bin/python2"
checking for references to /build in /nix/store/rld75xrs3n42sys61skvk5azjy1hz13w-recoll-1.23.7...
/nix/store/z6n4hjwsb707sl5kxgpphf2858jg889p-xapian-1.4.7
/nix/store/xfd4i94xl9hkm2v4m5fhmy2yjidlis1x-notmuch-0.27
/nix/store/ajxszsr69d81khwpmq86yimb5z414xfr-mu-1.0
/nix/store/rld75xrs3n42sys61skvk5azjy1hz13w-recoll-1.23.7
```
