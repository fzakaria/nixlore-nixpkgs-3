From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] pantheon: init at 5.0
Date: Mon, 10 Dec 2018 14:27:29 +0000
Message-ID: <48637.c445833708@nixpkgs.nixlore.dev>
In-Reply-To: <48637@nixpkgs.nixlore.dev>
References: <48637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48637#issuecomment-445833708
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> 

>>    I actually don't remember how this works in gnome or elementary. Last time I checked it would be unlocked on login because it was the users password.
>
>In GNOME, GDM pam module (IIRC) tries to unlock the default keyring with the login password. If the keyring password is different, it needs to be unlocked manually.

So I think we need `security.pam.services.lightdm.enableGnomeKeyring`?
