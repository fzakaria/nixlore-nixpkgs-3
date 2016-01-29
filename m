From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fontconfig service: disable when xserver is disabled too
Date: Fri, 29 Jan 2016 16:09:06 +0000
Message-ID: <12672.c176839532@nixpkgs.nixlore.dev>
In-Reply-To: <12672@nixpkgs.nixlore.dev>
References: <12672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12672#issuecomment-176839532
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note that there may be other places where we might want to enable `fontconfig` -- for example, CUPS (but I'm not sure it's actually used there).
