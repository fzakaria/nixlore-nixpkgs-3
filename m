From: "uzytkownik" <uzytkownik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Running 'GNOME on XOrg' doesn't start Gnome
Date: Sun, 24 May 2020 04:45:36 +0000
Message-ID: <87858.c633178532@nixpkgs.nixlore.dev>
In-Reply-To: <87858@nixpkgs.nixlore.dev>
References: <87858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/87858#issuecomment-633178532
X-GitHub-Login: uzytkownik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

More info - I run into some problems with vulkan so I tried logging as root. More information:

- Wayland: vulkan and gnome works
 - X + user A: vulkan and gnome autostart doesn't work
 - X + user B and root: vulkan and gnome autostart works

It seems therefore it is a permission issue with some graphics stuff.
