From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Warnings about uninitialized variables during GRUB install
Date: Sat, 18 Jul 2015 11:31:55 +0000
Message-ID: <8876@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/8876
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I got this warning when updating to latest master (49791a4dd46a604f04e3bdfdd9e3f513d9b6f389):
```
$ sudo nixos-rebuild switch -I nixpkgs=.
...
updating GRUB 2 menu...
Use of uninitialized value $efiMountPoint in scalar chomp at /nix/store/scz75l9qar1494fpg1y3mhsfdvy7q1pc-install-grub.pl line 456, <FILE> line 4.
Use of uninitialized value in string ne at /nix/store/scz75l9qar1494fpg1y3mhsfdvy7q1pc-install-grub.pl line 507.
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/8876
