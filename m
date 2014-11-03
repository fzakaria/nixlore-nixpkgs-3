From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Staging is unmergeable
Date: Mon, 03 Nov 2014 13:54:01 +0000
Message-ID: <4781.c61479743@nixpkgs.nixlore.dev>
In-Reply-To: <4781@nixpkgs.nixlore.dev>
References: <4781@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/4781#issuecomment-61479743
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, I think it will be better to just do the fontconfig change @edolstra suggested. I'm confident I can do it this week, unless someone does it first, of course. _(It's to save additional rebuild, as Hydra has problems to catch up, which probably slows down 14.11 stabilization.)_

I don't think the fontconfig changes should cause any of these problems you discuss here, as I'm running with it for weeks on my main desktop, and we really do want the new fontconfig in 14.11 anyway (AFAIK).
