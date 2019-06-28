From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Packaging the Deepin Desktop Environment
Date: Fri, 28 Jun 2019 17:09:51 +0000
Message-ID: <59023.c506809201@nixpkgs.nixlore.dev>
In-Reply-To: <59023@nixpkgs.nixlore.dev>
References: <59023@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/59023#issuecomment-506809201
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So I'm half guessing that they want you to be able to modify the user icon in `dde-control-center` using the icons there. And `dde-daemon` wants to set their default icon.

I don't think any of these things would require them to install files to `/var/lib/AccountsService/icons` because the dbus api has `SetIconFile`.
