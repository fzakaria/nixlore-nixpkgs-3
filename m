From: "giogadi" <giogadi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: "nix-env -qas" fails due to samba
Date: Thu, 05 Mar 2015 17:57:51 +0000
Message-ID: <6681@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6681
X-GitHub-Login: giogadi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

``` bash
luis$ nix-env --show-trace -qas                                                           
error: while evaluating the attribute ‘configureFlags’ of the derivation ‘samba-4.2.0’ at "/Users/luis/code/nixpkgs/pkgs/servers/samba/4.x.nix":33:3:
while evaluating ‘optional’ at "/Users/luis/code/nixpkgs/lib/lists.nix":105:20, called from "/Users/luis/code/nixpkgs/pkgs/servers/samba/4.x.nix":104:8:
value is null while a set was expected, at "/Users/luis/code/nixpkgs/pkgs/servers/samba/4.x.nix":104:29
```

I'm using nixpkgs from GitHub on OSX Yosemite. I just did a fresh pull a few minutes ago.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/6681
