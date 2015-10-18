From: "Zert" <Zert@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: emacs-24.5-mac-5.11 installation problem
Date: Sun, 18 Oct 2015 00:30:01 +0000
Message-ID: <10445@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10445
X-GitHub-Login: Zert
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Trying to install emacs-24.5-mac-5.11. See this:

```
trying ftp://ftp.math.s.chiba-u.ac.jp/emacs/emacs-24.5-mac-5.11.tar.gz
Warning: Transient problem: timeout Will retry in 1 seconds. 3 retries left.
Warning: Transient problem: timeout Will retry in 2 seconds. 2 retries left.
Warning: Transient problem: timeout Will retry in 4 seconds. 1 retries left.
curl: (6) Couldn't resolve host 'ftp.math.s.chiba-u.ac.jp'
error: cannot download emacs-24.5-mac-5.11.tar.gz from any mirror
builder for ‘/nix/store/knnp4iss8561rm8x7dijh6sxhfwzlsv3-emacs-24.5-mac-5.11.tar.gz.drv’ failed with exit code 1
cannot build derivation ‘/nix/store/8imj9v6ag40pbzy39g3cd4iv71pa3bpq-emacs-24.5-mac-5.11.drv’: 1 dependencies couldn't be built
error: build of ‘/nix/store/8imj9v6ag40pbzy39g3cd4iv71pa3bpq-emacs-24.5-mac-5.11.drv’ failed
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/10445
