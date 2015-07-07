From: "co-dan" <co-dan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] [darwin] Fix libiconv41 hash
Date: Tue, 07 Jul 2015 19:37:30 +0000
Message-ID: <8689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8689
X-GitHub-Login: co-dan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The libiconv41 sha256sum seemed to be incorrect. I guess the upstream archive was changed recently?

patching script interpreter paths in /nix/store/xmivkll9gpswgy4s0kl8qpq8p5x4zsg5-patch-2.7.5
building path(s) ‘/nix/store/5p2cv430dlag356ryjawxvflizjhn1qm-libiconv-41.tar.gz’

```
trying http://www.opensource.apple.com/tarballs/libiconv/libiconv-41.tar.gz
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100 4532k  100 4532k    0     0   261k      0  0:00:17  0:00:17 --:--:--  265k
output path ‘/nix/store/5p2cv430dlag356ryjawxvflizjhn1qm-libiconv-41.tar.gz’ should have sha256 hash ‘10q7yd35flr893nysn9i04njgks4m3gis7jivb9ra9dcb77gqdcn’, instead has ‘0sni1gx6i2h7r4r4hhwbxdir45cp039m4wi74izh4l0pfw7gywad’
```

---
GitHub: https://github.com/NixOS/nixpkgs/pull/8689
base-commit: 08ff83eab3ade9c923e36f03bc09d297bbe5e9f3
