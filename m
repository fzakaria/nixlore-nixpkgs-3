From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] breeze-icons: generate icon cache
Date: Tue, 18 Jul 2017 11:16:46 +0000
Message-ID: <27458.c316033506@nixpkgs.nixlore.dev>
In-Reply-To: <27458@nixpkgs.nixlore.dev>
References: <27458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27458#issuecomment-316033506
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> What if one uses other icon sets? (I don't)

The default `hicolor` icon set is handled by the system environment builder. Other icon sets need to be handled in the same way by their maintainers. I imagine the Gnome icon themes are already treated this way.
