From: "heydojo" <heydojo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: HiDPI support
Date: Thu, 14 Jan 2016 03:23:16 +0000
Message-ID: <12345.c171518412@nixpkgs.nixlore.dev>
In-Reply-To: <12345@nixpkgs.nixlore.dev>
References: <12345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12345#issuecomment-171518412
X-GitHub-Login: heydojo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
In the short term, there should be a way to make the current NixOS usable on such devices.
```

There is. We have already mentioned kde 5. I think gnome 3 may also support.

```
It would be helpful if the boot output is readable.
```

Would you mind explaining to me how and why that would be helpful?

```
So just set a lower resolution would help me.
```

https://nixos.org/nixos/options.html
services.xserver.extraDisplaySettings

```
In long term, the effort of individual Desktops and programs should get integrated into NixOS to play nice together with programs that are not optimized.
```

As already mentioned. Nothing can be done about gtk2 and qt4 applications.
Those tool kits are not developed anymore and will likely never support high dots per inch displays.
