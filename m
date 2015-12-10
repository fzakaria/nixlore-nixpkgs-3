From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Plasma's Breeze icon theme does not work in some applications
Date: Thu, 10 Dec 2015 16:00:00 +0000
Message-ID: <10758.c163669720@nixpkgs.nixlore.dev>
In-Reply-To: <10758@nixpkgs.nixlore.dev>
References: <10758@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10758#issuecomment-163669720
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is still present in Plasma 5.5.0. I suspect it has something to do with Breeze being an SVG-only theme, but I don't really have any evidence to support that. It's interesting to note that the desktop and Plasmoids aren't missing any icons, it's only applications. This is not really a critical bug because the Oxygen icons still work, but it's quite annoying.
