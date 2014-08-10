From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gnome3 improvements
Date: Sun, 10 Aug 2014 10:44:19 +0000
Message-ID: <247.c51711514@nixpkgs.nixlore.dev>
In-Reply-To: <247@nixpkgs.nixlore.dev>
References: <247@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/247#issuecomment-51711514
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, we could have such a meta-package instead (even a general function that creates the loader from a given list of packages and propagates the inputs). I'm relatively indifferent to that; it just seemed more natural to have it in librsvg directly when it's unlikely to be useful with different loaders anytime soon.
