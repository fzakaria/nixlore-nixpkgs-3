From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Package Apple's shell_cmds project
Date: Mon, 14 Dec 2015 14:44:20 +0000
Message-ID: <11707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11707
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`fish` is currently using `hostname` from its environment on Darwin (see #11691). It should probably just build [the Mac OS `hostname` utility from `shell_cmds`](http://www.opensource.apple.com/source/shell_cmds/shell_cmds-118/hostname/hostname.c).

---
GitHub: https://github.com/NixOS/nixpkgs/issues/11707
