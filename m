From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: switch-to-configuration not interpreted using perl
Date: Thu, 14 Feb 2019 13:30:31 +0000
Message-ID: <53672.c463627141@nixpkgs.nixlore.dev>
In-Reply-To: <53672@nixpkgs.nixlore.dev>
References: <53672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/53672#issuecomment-463627141
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I actually meant a third option: revert only [the upstream commit](https://lore.kernel.org/lkml/20181112160931.GA28463@redhat.com/T/#u) or its equivalent, for now, until we have a definite result from the discussion upstream.  (I'm not sure if it was backported without any modifications, though it seems likely.)
