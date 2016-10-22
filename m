From: "alexeymuranov" <alexeymuranov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: After upgrading to 16.09, cannot log in with GNOME 3.
Date: Sat, 22 Oct 2016 22:17:27 +0000
Message-ID: <19269.c255557328@nixpkgs.nixlore.dev>
In-Reply-To: <19269@nixpkgs.nixlore.dev>
References: <19269@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/19269#issuecomment-255557328
X-GitHub-Login: alexeymuranov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, if i check `nixos-option services.xserver.windowManager.default` as a root from a console, i get `Value: "none"`, etc.

I get the same result logging in with GNOME3 as my second user, for which everything works.
