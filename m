From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] qt5.wrapQtAppsHook: wrap more than just ELF's
Date: Thu, 25 Jul 2019 23:58:46 +0000
Message-ID: <65372.c515256839@nixpkgs.nixlore.dev>
In-Reply-To: <65372@nixpkgs.nixlore.dev>
References: <65372@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65372#issuecomment-515256839
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I expect that most scripts don't need to be wrapped, and I would prefer to use `isELF` + semi-manually wrap (using `wrapQtApp`) the minority of scripts that need to be wrapped.
