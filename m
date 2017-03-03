From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Support multiple configuration files (selectable from grub)
Date: Fri, 03 Mar 2017 22:46:49 +0000
Message-ID: <23458.c284091675@nixpkgs.nixlore.dev>
In-Reply-To: <23458@nixpkgs.nixlore.dev>
References: <23458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/23458#issuecomment-284091675
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Look for `profile` in the `nixos-rebuild` manpage:

```
$ nixos-rebuild switch -p test -I nixos-config=./test.nix
```

The new configuration will appear in the GRUB 2 submenu “NixOS - Profile 'test'”.
