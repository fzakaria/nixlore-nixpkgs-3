From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Gtk2 themes don't work in KDE unless gtk2 package is installed explicitly
Date: Thu, 26 Sep 2019 19:08:51 +0000
Message-ID: <69455.c535644850@nixpkgs.nixlore.dev>
In-Reply-To: <69455@nixpkgs.nixlore.dev>
References: <69455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/69455#issuecomment-535644850
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Could be https://github.com/NixOS/nixpkgs/pull/68492/commits/cc125810cb4f305c5bcee937648ff3704f13c472 or https://github.com/NixOS/nixpkgs/pull/68492/commits/6663a795a3da44555f01cc04b90edd4157306bbb.

I  believe those changes makes it want to lookup the theme engines from the system path, which aren't installed so it can't find them.
