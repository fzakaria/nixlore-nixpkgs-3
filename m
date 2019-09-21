From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: xfce4-14 cannot be enabled alongside some other desktop environemnts
Date: Sat, 21 Sep 2019 16:26:55 +0000
Message-ID: <69208.c533811154@nixpkgs.nixlore.dev>
In-Reply-To: <69208@nixpkgs.nixlore.dev>
References: <69208@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/69208#issuecomment-533811154
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@romildo I noticed this also and it's indeed not correct. I'll see if I can think a way to change the options so they can be used together. I know the one for networkmanager is a bit of an ugly hack to use the gnome3 package set for networkmanager packages.
