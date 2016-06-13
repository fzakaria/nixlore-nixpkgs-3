From: "mdorman" <mdorman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: python-Cython fails to build because source can't be downloaded.
Date: Mon, 13 Jun 2016 20:12:11 +0000
Message-ID: <16218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/16218
X-GitHub-Login: mdorman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Source no longer apparently available from upstream website.  They recommend using pypi.
### Steps to reproduce

Attempt to build `borgbackup`, as in [this hydra build](http://hydra.nixos.org/build/36807092/nixlog/4/raw):

```

trying http://www.cython.org/release/Cython-0.24.tar.gz
Warning: Transient problem: timeout Will retry in 1 seconds. 3 retries left.
Warning: Transient problem: timeout Will retry in 2 seconds. 2 retries left.
Warning: Transient problem: timeout Will retry in 4 seconds. 1 retries left.
curl: (6) Couldn't resolve host 'www.cython.org'
error: cannot download Cython-0.24.tar.gz from any mirror
builder for ‘/nix/store/y6hdh4fvxx2wp2cz8i5c952q2a11q6cm-Cython-0.24.tar.gz.drv’ failed with exit code 1
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/16218
