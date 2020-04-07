From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gnome-boxes: unable to use ISO installation media
Date: Tue, 07 Apr 2020 22:02:03 +0000
Message-ID: <84637.c610642426@nixpkgs.nixlore.dev>
In-Reply-To: <84637@nixpkgs.nixlore.dev>
References: <84637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/84637#issuecomment-610642426
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I didn't fully read everything on the linked issues, but this reads to me like "get the proposed fix into libvirt and ask for a release" and "bump gnome-boxes to 3.36.2".

If it's not feasible to get a libvirt release soon, and the patch is applied in other distros as well, we could `fetchpatch` the patch inside our nix derivation and apply it to libvirt.

Do you want to file 2 PRs doing this? ;-)
