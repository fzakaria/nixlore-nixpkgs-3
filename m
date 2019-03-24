From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/gnome3: make mimeapps desktop specific
Date: Sun, 24 Mar 2019 13:32:17 +0000
Message-ID: <58203.c475959693@nixpkgs.nixlore.dev>
In-Reply-To: <58203@nixpkgs.nixlore.dev>
References: <58203@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58203#issuecomment-475959693
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Will this work in flashback?

I see that the executable does 
```
export XDG_CURRENT_DESKTOP="GNOME-Flashback:GNOME"
```
and `GNOME` is still in there so I think it would.

Though that should probably be tested.
