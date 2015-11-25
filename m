From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] WIP: splitting packages into multiple outputs
Date: Wed, 25 Nov 2015 20:25:14 +0000
Message-ID: <7701.c159723193@nixpkgs.nixlore.dev>
In-Reply-To: <7701@nixpkgs.nixlore.dev>
References: <7701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7701#issuecomment-159723193
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the jobset! (I suppose the fetch error is transient.)

On NixCon unconference there was a general agreement that breaking icons and vlc is acceptable in master, especially when we still have quite some time until the next release.

I'm intentionally avoiding negatively named variables. The argument about suggesting the default isn't strong enough for me, but it the issue isn't important to me, if it's clear that a different naming is preferred (by the community).
