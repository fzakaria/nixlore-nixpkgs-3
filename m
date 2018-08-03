From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.imgaug: init at 0.2.6
Date: Fri, 03 Aug 2018 12:58:47 +0000
Message-ID: <43720.c410245619@nixpkgs.nixlore.dev>
In-Reply-To: <43720@nixpkgs.nixlore.dev>
References: <43720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43720#issuecomment-410245619
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43720&attempt_id=095fdb69-06a5-4eb7-b3db-ce69688ef5bf)

Attempted: python2.pkgs.imgaug, python3.pkgs.imgaug

Partial log (click to expand)
```
    return self._engine.get_loc(key)

-- Docs: http://doc.pytest.org/en/latest/warnings.html
 5 failed, 16889 passed, 1036 skipped, 11894 deselected, 37 xfailed, 2 xpassed, 6 warnings in 1520.07 seconds
builder for '/nix/store/v9g5l67xxd9vna2qljywd6kzkyihzkd7-python3.6-pandas-0.23.3.drv' failed with exit code 1
cannot build derivation '/nix/store/f4h17md0advik19jayq3izawhipgyc2i-python3.6-partd-0.3.8.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/iw12nkmh5n4r9klsqyd5z96aqn10z86x-python3.6-dask-0.18.2.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/6lzmz31fhxwdiysm7dza8h25691whp77-python3.6-scikit-image-0.14.0.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/g9iabmwclxy7lsn7c9h2i186aibznyv7-python3.6-imgaug-0.2.6.drv': 1 dependencies couldn't be built
error: build of '/nix/store/5bi6ca2gbwal42k2rahnl86611q89lpn-python2.7-imgaug-0.2.6.drv', '/nix/store/g9iabmwclxy7lsn7c9h2i186aibznyv7-python3.6-imgaug-0.2.6.drv' failed
```
