From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Implement graphicsmagick-imagemagick-compat
Date: Thu, 19 Apr 2018 04:45:29 +0000
Message-ID: <39130.c382608998@nixpkgs.nixlore.dev>
In-Reply-To: <39130@nixpkgs.nixlore.dev>
References: <39130@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39130#issuecomment-382608998
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@dtzWill I was thinking about a similar solution to override imagemagick. I see you introduce ```imagemagick_tiff``` that branches off ```imagemagick_light```. In my case I would need a similar ```imagemagick_png```. Perhaps a more reusable attribute would be ```imagemagick_nosvg``` to come without librsvg.
