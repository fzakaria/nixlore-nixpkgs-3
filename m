From: "alinnow" <alinnow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: seahorse: couldn't add keyring - no such secret collection at path: /
Date: Fri, 02 Aug 2019 11:46:18 +0000
Message-ID: <14966.c517670802@nixpkgs.nixlore.dev>
In-Reply-To: <14966@nixpkgs.nixlore.dev>
References: <14966@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14966#issuecomment-517670802
X-GitHub-Login: alinnow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I also needed to add
```
programs.dconf.enable = true;
```
and remove
```
services.dbus.socketActivated = true;
```
