From: "lucabrunox" <lucabrunox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: upower -d reporting 0% battery
Date: Tue, 10 Jun 2014 13:03:34 +0000
Message-ID: <2884.c45610153@nixpkgs.nixlore.dev>
In-Reply-To: <2884@nixpkgs.nixlore.dev>
References: <2884@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/2884#issuecomment-45610153
X-GitHub-Login: lucabrunox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Right, never said we should switch to the default after all. That's why I've packaged it as upower_99 (because gnome 3.12 needed it).
Also upower is usually needed just for desktops, it's enabled by desktop managers. And for what concerns gnome 3.12 it runs fine.
