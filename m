From: "knedlsepp" <knedlsepp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: gitlab doesn't work on non-NixOS host systems
Date: Thu, 10 Dec 2015 07:56:42 +0000
Message-ID: <11592@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11592
X-GitHub-Login: knedlsepp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When trying to install gitlab using `nix-env -i gitlab` on openSUSE11, the installation process crashes with the error:

```
...
2907 /tmp/nix-build-gitlab-7.4.2.drv-0/config/environment.rb

* Process memory map:

00400000-00401000 r-xp 00000000 00:1c 24189700                           ~/opt/nix-mnt/nix-1.10-x86_64-linux/store/i2sy75caqgk7x1yl33aaschykqqg87ax-ruby-2.1.3-p0/bin/ruby
00600000-00601000 rwxp 00000000 00:1c 24189700                           ~/opt/nix-mnt/nix-1.10-x86_64-linux/store/i2sy75caqgk7x1yl33aaschykqqg87ax-ruby-2.1.3-p0/bin/ruby
...
...
You may have encountered a bug in the Ruby interpreter or extension libraries.
```

How can I fix this problem?

[crash.log.txt](https://github.com/NixOS/nixpkgs/files/57752/crash.log.txt)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/11592
