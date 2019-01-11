From: "liori" <liori@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Dead link to boehm-gc-7.6.0-sys_select.patch
Date: Fri, 11 Jan 2019 17:01:18 +0000
Message-ID: <53809@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/53809
X-GitHub-Login: liori
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

```
building '/home/liori/nix/store/9bbp05wgdg6j4jfhvqdwy3ig1xlgrnjb-boehm-gc-7.6.0-sys_select.patch.drv'...                                                                                                                                [6/1852]
            
trying https://gitweb.gentoo.org/proj/musl.git/plain/dev-libs/boehm-gc/files/boehm-gc-7.6.0-sys_select.patch
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current                                                                                                                                                               
                                 Dload  Upload   Total   Spent    Left  Speed
  0     0    0     0    0     0      0      0 --:--:--  0:00:01 --:--:--     0
curl: (22) The requested URL returned error: 404 Not found                                                                                                                                                                                    
error: cannot download boehm-gc-7.6.0-sys_select.patch from any mirror                                                                                                                                                                        
builder for '/home/liori/nix/store/9bbp05wgdg6j4jfhvqdwy3ig1xlgrnjb-boehm-gc-7.6.0-sys_select.patch.drv' failed with exit code 1
cannot build derivation '/home/liori/nix/store/r3an9qm984xmmlmwii09nzr0fm3pqcid-boehm-gc-8.0.0.drv': 1 dependencies couldn't be built
building '/home/liori/nix/store/mivxx4hjq1sfdsq8a6hmssps0q22xnlh-glibc-2.26.patch.drv'...
cannot build derivation '/home/liori/nix/store/6hbhxxd95259c1xcyhnab1nsvpvhxcf4-nix-2.1.3.drv': 1 dependencies couldn't be built
error: build of '/home/liori/nix/store/6hbhxxd95259c1xcyhnab1nsvpvhxcf4-nix-2.1.3.drv' failed
```

### Steps to reproduce

Tried to compile `nix` as the first package after bootstrapping a nix install manually.

## Technical details

liori:~/Programy/nix-lioried/nix-boot% nix-shell -p nix-info --run "nix-info -m"
error: file 'nixpkgs' was not found in the Nix search path (add it using $NIX_PATH or -I), at (string):1:13

---
GitHub: https://github.com/NixOS/nixpkgs/issues/53809
