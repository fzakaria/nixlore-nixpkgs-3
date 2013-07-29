From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Submit/gtk and more
Date: Mon, 29 Jul 2013 00:03:18 +0000
Message-ID: <517.c21694073@nixpkgs.nixlore.dev>
In-Reply-To: <517@nixpkgs.nixlore.dev>
References: <517@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517#issuecomment-21694073
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I looked at this more thoroughly, and it seems to me that the introspection data isn't really a big part, locale is usually much larger (and mostly unused as well). Thus, I would keep it as it is now.

I solved conflicts against x-updates here https://github.com/vcunat/nixpkgs/commits/vlada/introspection (simple). I would merge it, only colord seems outdated (maybe others as well, I haven't tried to build all yet). Do you have some updates for this in your repos?
