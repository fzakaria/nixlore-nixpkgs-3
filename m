From: "basvandijk" <basvandijk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos: make daemons run as non-root
Date: Fri, 03 Aug 2018 10:11:27 +0000
Message-ID: <41092.c410209738@nixpkgs.nixlore.dev>
In-Reply-To: <41092@nixpkgs.nixlore.dev>
References: <41092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/41092#issuecomment-410209738
X-GitHub-Login: basvandijk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I see all the graphite services define `User = "graphite"; Group = "graphite";` so I'll check that off your list.

EDIT: although most services have a `preStart` which is running as root right? Unchecking again...
