From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: texlive 'lastpage' needs update
Date: Wed, 20 Apr 2016 21:09:27 +0000
Message-ID: <14857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14857
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can no longer build

```
pkgs.texlive.combine { inherit (pkgs.texlive) scheme-medium lastpage; };
```

on `master`:

```
trying http://ftp.math.utah.edu/pub/tex/historic/systems/texlive/2015/tlnet-final/archive/lastpage.tar.xz
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100  3532  100  3532    0     0   4049      0 --:--:-- --:--:-- --:--:--  6925
output path ‘/nix/store/y6nngzrcdmi1vhraqswvhrpjl3wsp7jd-lastpage.tar.xz’ has md5 hash ‘3c133a17250306dceec19202d3823bd7’ when ‘ada3b026e2b95f5f767f258f9cdd3fa2’ was expected
```

I'm not sure how to recover from this issue?

Cc: @vcunat

---
GitHub: https://github.com/NixOS/nixpkgs/issues/14857
