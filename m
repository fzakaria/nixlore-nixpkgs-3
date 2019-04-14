From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/gdm: use provided PAM login configuration wherever possible
Date: Sun, 14 Apr 2019 00:34:47 +0000
Message-ID: <21860.c482907326@nixpkgs.nixlore.dev>
In-Reply-To: <21860@nixpkgs.nixlore.dev>
References: <21860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21860#issuecomment-482907326
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok so all the correct keyrings are created on login with GNOME.

I'm wondering if we can use `use_authtok`?
It's described as
> the PAM module will use the provided new authentication token (new password) and will not request one from the user, even if none is available.

but that's not really in scope of this change.

Edit: 
noticing you've done that already before syncing this change.
