From: "jwiegley" <jwiegley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] RFC: collectd: enable a bunch of plugins (by adding more deps)
Date: Sun, 22 Jun 2014 23:55:49 +0000
Message-ID: <2951.c46796805@nixpkgs.nixlore.dev>
In-Reply-To: <2951@nixpkgs.nixlore.dev>
References: <2951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2951#issuecomment-46796805
X-GitHub-Login: jwiegley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'd like to see a collectPackages subspace, perhaps, which allows users to install the plugins they want and then activate them if they are installed (for example, the way that emacsPackages can be added to the system).  Using overrideDerivation is another option, but a bit more manual.  However, since this seems like more of a NixOS issue, I'll defer to those who use that platform.
