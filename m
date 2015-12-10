From: "mikesperber" <mikesperber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Can't install from git on Mac OS X: wrong sha256 hash
Date: Thu, 10 Dec 2015 10:21:38 +0000
Message-ID: <11593@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11593
X-GitHub-Login: mikesperber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm trying to follow the instructions here:

https://nixos.org/wiki/Nix_on_OS_X

When I do:

`nix-env -iA nixpkgs.nixUnstable`

I get:

```
trying http://ftpmirror.gnu.org/bash/bash-4.3-patches/bash43-042
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100   337  100   337    0     0    522      0 --:--:-- --:--:-- --:--:--  1693
100  1535  100  1535    0     0   2178      0 --:--:-- --:--:-- --:--:--  2178
output path ‘/nix/store/pdwz581jbf27cm2lvmngrhnrbyd5bv7a-bash43-042’ should have sha256 hash ‘1bwhssay66n75fy0pxcrwbm032s6fvfg7dblzbrzzn5k38a56nmp’, instead has ‘06a90k0p6bqc4wk2dsmapna69124an76xvlnlj3xm497vci968dc’
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/11593
