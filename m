From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] pantheon: init at 5.0
Date: Wed, 07 Nov 2018 17:56:22 +0000
Message-ID: <48637.c436717257@nixpkgs.nixlore.dev>
In-Reply-To: <48637@nixpkgs.nixlore.dev>
References: <48637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48637#issuecomment-436717257
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@davidak 
That output is really confusing when it can't find the default plank themes.
I would think it would be able to find plank in XDG_DATA_DIRS.

Can you see if you can reproduce this issue after moving `~/.config ~/.local ~/.cache` out so they can be recreated?
