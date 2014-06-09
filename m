From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [haskell] X11-rm-0.2: A binding to the resource management functions missing from X11.
Date: Mon, 09 Jun 2014 08:08:06 +0000
Message-ID: <2869.c45469470@nixpkgs.nixlore.dev>
In-Reply-To: <2869@nixpkgs.nixlore.dev>
References: <2869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2869#issuecomment-45469470
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Those warnings are probably harmless. Dependencies are checked at _compile-time_. If they would not exist, then the package wouldn't build.
