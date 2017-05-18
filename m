From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: firefox: Not respecting 'services.xserver.dpi' after moving to GTK3
Date: Thu, 18 May 2017 15:30:29 +0000
Message-ID: <25023.c302440897@nixpkgs.nixlore.dev>
In-Reply-To: <25023@nixpkgs.nixlore.dev>
References: <25023@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25023#issuecomment-302440897
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'd like to use the gtk+ patch, as it's the most sensible behaviour and should make GTK applications work *just like everything else does* without extra config, but it's incredibly impractical to do only for myself due to the huge amount of building (including webkit…) my laptop would have to do for this. So personally I'd prefer for the patch that gtk+ rejected to just get included with nixpkgs.
