From: "garbas" <garbas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: i3-gaps as a package/package option?
Date: Tue, 29 Mar 2016 00:24:08 +0000
Message-ID: <14142.c202641036@nixpkgs.nixlore.dev>
In-Reply-To: <14142@nixpkgs.nixlore.dev>
References: <14142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14142#issuecomment-202641036
X-GitHub-Login: garbas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@sheenobu you can already override existing i3 `src` via common nix ways

as another way we could add `package` option (which defaults to i3). this would follow how other nixos modules are done (eg. look at postgresql).

makes sense?
