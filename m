From: "alexeymuranov" <alexeymuranov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [nixos] Cannot set password after turning off users.mutableUsers
Date: Mon, 25 Aug 2014 15:55:19 +0000
Message-ID: <3788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/3788
X-GitHub-Login: alexeymuranov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In NixOS, i have set `users.mutableUsers` to `false`, rebuilt the system, and on the next reboot i could only log in as **root** with empty password.  I tried to run `passwd`, but received the error message:

> passwd: cannot run `/nix/var/nix/profiles/default/bin/passwd': No such file or directory

---
GitHub: https://github.com/NixOS/nixpkgs/issues/3788
