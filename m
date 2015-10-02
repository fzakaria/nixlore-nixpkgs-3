From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Atom plugin cannot find shared libraries
Date: Fri, 02 Oct 2015 06:40:36 +0000
Message-ID: <10172.c144936537@nixpkgs.nixlore.dev>
In-Reply-To: <10172@nixpkgs.nixlore.dev>
References: <10172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10172#issuecomment-144936537
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We currently use debian package and just provide our libraries to it. See https://github.com/NixOS/nixpkgs/blob/master/pkgs/applications/editors/atom/default.nix#L10

Not sure what package libgtk-x11 is coming from
