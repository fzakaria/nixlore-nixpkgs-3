From: "chris-martin" <chris-martin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Better mirror for latex packages at lipa.ms.mff.cuni.cz?
Date: Mon, 03 Jul 2017 19:59:50 +0000
Message-ID: <27100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27100
X-GitHub-Login: chris-martin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This site `lipa.ms.mff.cuni.cz` appears to be down, causing some latex package builds to fail.

```
building path(s) ‘/nix/store/5m0ls3hc0qklqp5kzc9ayv3v53wnlfv6-marginfix-1.1’
building path(s) ‘/nix/store/xfzbrkii39pl7p0d46dr93y8d2vx002a-tikz-cd-0.9e’

trying http://lipa.ms.mff.cuni.cz/~cunav5am/nix/texlive-2016/tikz-cd.tar.xz
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
trying http://lipa.ms.mff.cuni.cz/~cunav5am/nix/texlive-2016/marginfix.tar.xz
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
  0     0    0     0    0     0      0      0 --:--:--  0:02:06 --:--:--     0curl: (7) Failed to connect to lipa.ms.mff.cuni.cz port 80: Connection timed out
curl: (7) Failed to connect to lipa.ms.mff.cuni.cz port 80: Connection timed out
error: cannot download marginfix-1.1 from any mirror
error: cannot download tikz-cd-0.9e from any mirror
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/27100
