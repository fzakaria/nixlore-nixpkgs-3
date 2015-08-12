From: "retrry" <retrry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Can't install nix on Darwin
Date: Wed, 12 Aug 2015 11:50:56 +0000
Message-ID: <9215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9215
X-GitHub-Login: retrry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hello,
I'm trying to install nix on my MacBook Pro with (10.10.4 version of OS X) and I get error:

```
$ curl https://nixos.org/nix/install | sh
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100  1330  100  1330    0     0   1400      0 --:--:-- --:--:-- --:--:--  1400
unpacking Nix binary tarball for x86_64-darwin from `https://nixos.org/releases/nix/nix-1.9/nix-1.9-x86_64-darwin.tar.bz2'...
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100 27.0M  100 27.0M    0     0  1869k      0  0:00:14  0:00:14 --:--:-- 2126k
performing a single-user installation of Nix...
copying Nix to /nix/store........................
initialising Nix database...
replacing old ‘nix-1.9’
installing ‘nix-1.9’
building path(s) ‘/nix/store/306py0frikbrgyxgd476viaxz9m7hjab-user-environment’
dyld: Library not loaded: /usr/lib/libSystem.B.dylib
  Referenced from: /nix/store/kp4f6acmkhslpsy6zc9v2x7jzn9417b5-perl-5.20.1/bin/perl
  Reason: no suitable image found.  Did find:
    /usr/lib/libSystem.B.dylib: stat() failed with errno=1
    /usr/lib/libSystem.B.dylib: stat() failed with errno=1
builder for ‘/nix/store/i0nf8c7mc0dsjklrg0hl31ll33vxpikk-user-environment.drv’ failed due to signal 5 (Trace/BPT trap: 5)
error: build of ‘/nix/store/i0nf8c7mc0dsjklrg0hl31ll33vxpikk-user-environment.drv’ failed
nix-binary-tarball-unpack/nix-1.9-x86_64-darwin/install: unable to install Nix into your default profile
```

I have Xcode installed.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/9215
