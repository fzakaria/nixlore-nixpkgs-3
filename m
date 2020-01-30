From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: lightdm can't start a GNOME wayland session
Date: Thu, 30 Jan 2020 10:54:03 +0000
Message-ID: <56342.c580197966@nixpkgs.nixlore.dev>
In-Reply-To: <56342@nixpkgs.nixlore.dev>
References: <56342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/56342#issuecomment-580197966
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

LightDM can now start wayland sessions, it needed a patch upstream that I provided
* https://github.com/NixOS/nixpkgs/commit/2cb421afb977e2be7ca8694996c1fb39200ead03

However it is broken with GNOME still. Haven't had time to debug it.
