From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.histbook: init at 1.2.3
Date: Fri, 05 Oct 2018 20:15:53 +0000
Message-ID: <47929.c427486300@nixpkgs.nixlore.dev>
In-Reply-To: <47929@nixpkgs.nixlore.dev>
References: <47929@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47929#issuecomment-427486300
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47929&attempt_id=cd6457cb-4452-4a6d-8140-b0d1c8daa5e7)

Attempted: python2Packages.histbook, python3Packages.histbook

Partial log (click to expand)
```
  /nix/store/3pwdm1xqvyqj2y9hb0rvszj4jqjpdr2f-python3.6-pandas-0.23.4/lib/python3.6/site-packages/pandas/core/internals.py:312: FutureWarning: Using a non-tuple sequence for multidimensional indexing is deprecated; use `arr[tuple(seq)]` instead of `arr[seq]`. In the future this will be interpreted as an array index, `arr[np.array(seq)]`, which will result either in an error or a different result.
    return self.values[slicer]
  /nix/store/3pwdm1xqvyqj2y9hb0rvszj4jqjpdr2f-python3.6-pandas-0.23.4/lib/python3.6/site-packages/pandas/core/indexes/datetimelike.py:428: FutureWarning: Using a non-tuple sequence for multidimensional indexing is deprecated; use `arr[tuple(seq)]` instead of `arr[seq]`. In the future this will be interpreted as an array index, `arr[np.array(seq)]`, which will result either in an error or a different result.
    result = getitem(key)

-- Docs: https://docs.pytest.org/en/latest/warnings.html
 5 failed, 16897 passed, 1027 skipped, 11896 deselected, 37 xfailed, 2 xpassed, 10 warnings in 600.04 seconds
builder for '/nix/store/62v3rqb77cqxjrx6r7ln3fl3ii8yz885-python3.6-pandas-0.23.4.drv' failed with exit code 1
cannot build derivation '/nix/store/sfhya08smkhwl0w633786xyx85fq2ihw-python3.6-histbook-1.2.3.drv': 1 dependencies couldn't be built
error: build of '/nix/store/sfhya08smkhwl0w633786xyx85fq2ihw-python3.6-histbook-1.2.3.drv', '/nix/store/v2z0ky834l6lj3dwj6svs9kxqic23d7d-python2.7-histbook-1.2.3.drv' failed
```
