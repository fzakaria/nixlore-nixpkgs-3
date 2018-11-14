From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: xfce4 and dbus issues
Date: Wed, 14 Nov 2018 21:50:21 +0000
Message-ID: <50355.c438831557@nixpkgs.nixlore.dev>
In-Reply-To: <50355@nixpkgs.nixlore.dev>
References: <50355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/50355#issuecomment-438831557
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@mogorman
For now you should just delete your user dconf database at `$HOME/.config/dconf/user`.
