From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] imagemagick: add liquid rescale build option
Date: Tue, 19 Jan 2021 12:45:16 +0000
Message-ID: <83149.c762818334@nixpkgs.nixlore.dev>
In-Reply-To: <83149@nixpkgs.nixlore.dev>
References: <83149@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83149#issuecomment-762818334
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Hmm... not really sure what to make of this error. I'm not able to reproduce it.

This is not an error but additional feedback.

> It's worth noting I'm only on x86-64. Perhaps the bot built it on another arch?

Only building on amd64.

When you take a look at https://github.com/DieracDelta/nixpkgs/blob/fix/imagemagick-default/pkgs/applications/graphics/ImageMagick/default.nix#L89 you will see the lines mentioned in the comment. They are not actually applied. Maybe they need an update or are outdated and can be removed.
