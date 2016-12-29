From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: font-manager looks terrible
Date: Thu, 29 Dec 2016 23:59:55 +0000
Message-ID: <21454.c269712574@nixpkgs.nixlore.dev>
In-Reply-To: <21454@nixpkgs.nixlore.dev>
References: <21454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21454#issuecomment-269712574
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`nix-env -iA nixos.gnome3.adwaita-icon-theme` might fix the icons issue. I think the problem here is that it doesn't entirely make sense for an application to depend on a specific icon theme, but it still needs to get icons from somewhere.
