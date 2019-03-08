From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Gnome 3.32
Date: Fri, 08 Mar 2019 19:52:01 +0000
Message-ID: <57027.c471054861@nixpkgs.nixlore.dev>
In-Reply-To: <57027@nixpkgs.nixlore.dev>
References: <57027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57027#issuecomment-471054861
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> see if any packages have libhandy suppert (eg. gnome-contacts ships its own, but we should probably use the system package).

Here's a nice little list that shows which applications have libhandy support
* https://gitlab.gnome.org/Community/Purism/libhandy#documentation

I don't like how they all have their own subprojects for libhandy, perhaps they should have an option to use the system package. Should be useful for distros in general.
