From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "nixos/desktop-managers/xterm: Disable by default"
Date: Sat, 05 Oct 2019 17:55:17 +0000
Message-ID: <70182.c538673452@nixpkgs.nixlore.dev>
In-Reply-To: <70182@nixpkgs.nixlore.dev>
References: <70182@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70182#issuecomment-538673452
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, it appears at least in lightdm this failure feedback is greeter side
* https://github.com/elementary/greeter/pull/335

I guess lightdm-gtk-greeter lacks code like that ^ @Ericson2314.
