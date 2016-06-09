From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: xfce4-power-man crash on resume from suspend
Date: Thu, 09 Jun 2016 16:29:15 +0000
Message-ID: <8595.c224950120@nixpkgs.nixlore.dev>
In-Reply-To: <8595@nixpkgs.nixlore.dev>
References: <8595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/8595#issuecomment-224950120
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It doesn't show the icon in notification area anymore, though I see it does keep running and reacting to some events. And, at some points, e.g. when running `xfce4-power-manager-settings`, it gets stalled due to the _daemon's text output_ demanding authentication.

```
==== AUTHENTICATING FOR org.freedesktop.policykit.exec ===
Authentication is needed to run `/nix/store/afwxrhl85m8d3mgapf3av9k894cadk5h-xfce4-power-manager-1.6.0/sbin/xfpm-power-backlight-helper' as the super user
...
```
