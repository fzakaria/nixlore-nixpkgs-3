From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gf2x: disable hardware-specific code
Date: Wed, 11 Dec 2019 09:56:03 +0000
Message-ID: <45299.c564465909@nixpkgs.nixlore.dev>
In-Reply-To: <45299@nixpkgs.nixlore.dev>
References: <45299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45299#issuecomment-564465909
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the heads-up! Unfortunately NTL is not yet compatible with the new release, so we'll have to wait a bit. I've contacted the NTL author via email.

Keep in mind that updating gf2x for nix (and probably other distros) would be a lot smoother if there were a [predictable download link](https://gforge.inria.fr/tracker/index.php?func=detail&aid=21704&group_id=1874&atid=6982). In that case our automated tooling could suggest an update and we would just need to approve it.
