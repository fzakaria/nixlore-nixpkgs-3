From: "langston-barrett" <langston-barrett@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: User `pulse` is missing
Date: Thu, 29 Sep 2016 03:53:51 +0000
Message-ID: <5403.c250364298@nixpkgs.nixlore.dev>
In-Reply-To: <5403@nixpkgs.nixlore.dev>
References: <5403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/5403#issuecomment-250364298
X-GitHub-Login: langston-barrett
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can't seem to find any mention of `pulseaudio-sytem.conf`: https://github.com/NixOS/nixpkgs/search?utf8=%E2%9C%93&q=pulseaudio-system.conf

However, I can confirm it appears on my system:

```
/nix/store > ag -g "pulseaudio-system.conf"
hschpj8gjklmlsn888zlqv4rkf899hb8-pulseaudio-9.0/etc/dbus-1/system.d/pulseaudio-system.conf
pmp2a1wyv0qk4rid9cgqhxawdmqk24kg-pulseaudio-9.0/etc/dbus-1/system.d/pulseaudio-system.conf
8d8rf3k18v1gikwxcmff426f2c05pkki-pulseaudio-9.0/etc/dbus-1/system.d/pulseaudio-system.conf
```
