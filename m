From: "andrewrk" <andrewrk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: installer: black screen when I type `start display-manager`
Date: Tue, 27 Jan 2015 01:09:58 +0000
Message-ID: <6001@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6001
X-GitHub-Login: andrewrk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm trying to give NixOS a try with VirtualBox  4.3.6 r91406.

HostOS: `(Ubuntu 14.10) Linux andy-bx 3.16.0-25-generic #33-Ubuntu SMP Tue Nov 4 12:06:54 UTC 2014 x86_64 x86_64 x86_64 GNU/Linux`

When I boot, it gets to this part:

```
Log in as "root" with an empty password. Type `start display-manager` to
start the graphical user interface.

nixos login: root

[root@nixos:~]# start display-manager
```

At this point the screen resizes and turns all black, and it hangs there indefinitely.

NixOS 14.12.335.676e8d7

---
GitHub: https://github.com/NixOS/nixpkgs/issues/6001
