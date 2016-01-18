From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: System fails to build after latest unstable update
Date: Mon, 18 Jan 2016 23:49:08 +0000
Message-ID: <12461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12461
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm getting this error which I can't understand what is causing it:

```
fetching path ‘/nix/store/0qlk72qa0lqjk9056aiblbd1mdmh77m6-linux-4.4’...
fetching path ‘/nix/store/jrgj43pfpashkgis8zanky1h2wxrfpqd-dbus-libs-1.8.20’...
fetching path ‘/nix/store/lnc2jfgb8hqx3ff0i9c1drsbks7640pf-dejavu-fonts-2.35’...
building path(s) ‘/nix/store/992d7fkp6h4p8d3saxas7f0in8fzg5xc-etc-os-release’

*** Downloading ‘https://cache.nixos.org/nar/0sv8a0il3s6jzjd7x7s1ylq9zxsj7wfqxpdmjykcy426z9zih85v.nar.xz’ (signed by ‘cache.nixos.org-1’) to ‘/nix/store/0qlk72qa0lqjk9056aiblbd1mdmh77m6-linux-4.4’...
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
*** Downloading ‘https://cache.nixos.org/nar/0jsks4pfncfy8sk1zyyvqh4jjkyi8s16sbnps1xm3l03qhagrxnd.nar.xz’ (signed by ‘cache.nixos.org-1’) to ‘/nix/store/jrgj43pfpashkgis8zanky1h2wxrfpqd-dbus-libs-1.8.20’...
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
*** Downloading ‘https://cache.nixos.org/nar/1kslfiqdrb26n2yncfqj3s8khp1l36g5w2kjl7j1i6sjirp7863d.nar.xz’ (signed by ‘cache.nixos.org-1’) to ‘/nix/store/lnc2jfgb8hqx3ff0i9c1drsbks7640pf-dejavu-fonts-2.35’...
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0/nix/store/9krlzvny65gdc8s7kpb6lkx8cd02c25b-default-builder.sh: line 1: source: /nix/store/9ndszsw5gziw31xx9d9bc3bfxk1x5bmm-stdenv/setup: cannot execute binary file
builder for ‘/nix/store/bkfmqi9iwk16kzqqw0q1fr89kix3hlk9-etc-os-release.drv’ failed with exit code 126
fetching path ‘/nix/store/9n5lxh127wx5lg4a2wfxybmrn8xgvrm6-Diff-0.3.2’...
cannot build derivation ‘/nix/store/f2xqpz13cp2c3m7gss5pi4hcj7ni5v7y-etc.drv’: 1 dependencies couldn't be built
killing process 30383
killing process 30376
killing process 30382
building path(s) ‘/nix/store/71xkihc8qz5i995my16pw39vpissxmxs-initrd-fsinfo’
building path(s) ‘/nix/store/vv7nabw1y63abs5la0w9pqlyci0vwvlw-mdadm.conf’
building path(s) ‘/nix/store/4l3nkwjv4z2lvkhxr1i94f4lqw5isswn-mirrors-list’
killing process 30397
cannot build derivation ‘/nix/store/fzvrpqdmjqj8r6yn29cibyh7l3qyfcv8-nixos-system-wigfrid-16.03pre75426.2d681fd.drv’: 1 dependencies couldn't be built
error: build of ‘/nix/store/fzvrpqdmjqj8r6yn29cibyh7l3qyfcv8-nixos-system-wigfrid-16.03pre75426.2d681fd.drv’ failed

```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/12461
