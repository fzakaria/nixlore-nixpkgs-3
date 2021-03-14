From: "variadico" <variadico@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: System-wide gsettings override do not work in gnome3
Date: Sun, 14 Mar 2021 06:36:07 +0000
Message-ID: <66554.c798843540@nixpkgs.nixlore.dev>
In-Reply-To: <66554@nixpkgs.nixlore.dev>
References: <66554@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/66554#issuecomment-798843540
X-GitHub-Login: variadico
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I ran into this myself.

And a quick look at Discourse shows others too:
https://discourse.nixos.org/t/gnome3-settings-via-configuration-nix/5121

```
services.xserver.desktopManager.gnome3.extraGSettingsOverrides = ''
[org.gnome.desktop.background]
picture-uri='file://home/alexey/my-background.jpg'
'';
```
