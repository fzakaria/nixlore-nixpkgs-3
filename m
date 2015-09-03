From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] environment.pathsToLink = [ "/share" ];
Date: Thu, 03 Sep 2015 10:29:23 +0000
Message-ID: <9622.c137403324@nixpkgs.nixlore.dev>
In-Reply-To: <9622@nixpkgs.nixlore.dev>
References: <9622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9622#issuecomment-137403324
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It could depend on xserver being enabled, but if you don't have it, you likely won't install much stuff providing these paths. So far I can think of:

```
# common desktop locations
"/share/mime" "/share/icons" "/share/themes"
# http://standards.freedesktop.org/menu-spec/1.1/
"/share/menus" "/share/applications" "/share/desktop-directories"
```
