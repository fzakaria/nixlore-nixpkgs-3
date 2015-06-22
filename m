From: "obadz" <obadz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [grub] "set gfxmode=640x480" should become "set gfxmode=auto"
Date: Mon, 22 Jun 2015 15:19:05 +0000
Message-ID: <5514.c114151150@nixpkgs.nixlore.dev>
In-Reply-To: <5514@nixpkgs.nixlore.dev>
References: <5514@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/5514#issuecomment-114151150
X-GitHub-Login: obadz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That sounds reasonable, but can we expose that as an option so that those with hidpi can do grub.gfxmode = "640x480" or something of that sort?
