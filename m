From: "0xABAB" <0xABAB@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Two slashes in URL which should be one slash
Date: Sun, 24 Apr 2016 14:42:06 +0000
Message-ID: <14948@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14948
X-GitHub-Login: 0xABAB
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Notice the two slashes:

```
 nix-channel --update
downloading Nix expressions from ‘https://nixos.org/releases/nixos/16.03/nixos-16.03.616.4ac4b35//nixexprs.tar.xz’...
```

 while I have

```
nix-channel --list
nixos https://nixos.org/channels/nixos-16.03
```

It might "work", but it is -- again -- sloppy.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/14948
