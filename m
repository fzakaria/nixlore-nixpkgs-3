From: "svend" <svend@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: mkcue: Upstream source is returning 404
Date: Sun, 03 Jan 2016 06:35:39 +0000
Message-ID: <12102@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12102
X-GitHub-Login: svend
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
these derivations will be built:
  /nix/store/jsgzcnnwnyjgzl63082gl7sw1q8n21xs-mkcue-1.tar.bz2.drv
  /nix/store/617ydmqqqz0dlbpv3cp67a507n3azx4x-mkcue-1.drv
building path(s) ‘/nix/store/xksld3xfgmrsaxpyi21iwqzh2s2ry4v3-mkcue-1.tar.bz2’

trying https://diplodocus.org/dist/audio/mkcue-1.tar.bz2
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0curl: (22) The requested URL returned error: 404 Not Found
error: cannot download mkcue-1.tar.bz2 from any mirror
builder for ‘/nix/store/jsgzcnnwnyjgzl63082gl7sw1q8n21xs-mkcue-1.tar.bz2.drv’ failed with exit code 1
cannot build derivation ‘/nix/store/617ydmqqqz0dlbpv3cp67a507n3azx4x-mkcue-1.drv’: 1 dependencies couldn't be built
error: build of ‘/nix/store/617ydmqqqz0dlbpv3cp67a507n3azx4x-mkcue-1.drv’ failed
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/12102
