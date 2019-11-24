From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: accountsservice .face icons/avatars do not work out of the box on NixOS
Date: Sun, 24 Nov 2019 09:59:43 +0000
Message-ID: <73976.c557873785@nixpkgs.nixlore.dev>
In-Reply-To: <73976@nixpkgs.nixlore.dev>
References: <73976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/73976#issuecomment-557873785
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Still not sure why the property stays `.face` when it should still make a copy of it and use this
* https://gitlab.freedesktop.org/accountsservice/accountsservice/blob/master/src/user.c#L136

I'm betting just setting an IconFile with whatever program will produce the expected behavior.
