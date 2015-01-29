From: "Mayeu" <Mayeu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Creating a package that add a console keymap
Date: Thu, 29 Jan 2015 15:57:49 +0000
Message-ID: <6060.c72049088@nixpkgs.nixlore.dev>
In-Reply-To: <6060@nixpkgs.nixlore.dev>
References: <6060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6060#issuecomment-72049088
X-GitHub-Login: Mayeu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From `ls /nix/store/4x0shsb64vxdimk8cpp0v4gd8lfk9kv6-kbd-1.15.3/share/keymaps/i386/dvorak/`:

```
ANSI-dvorak.map.gz  dvorak-l.map.gz  dvorak-r.map.gz   no.map.gz
dvorak-fr.map.gz    dvorak.map.gz    dvorak-ru.map.gz
```

There is only language variant of the keymap. I also check the sources of `kbd` and it is not present by default.
