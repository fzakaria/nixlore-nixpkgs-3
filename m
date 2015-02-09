From: "shlevy" <shlevy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kill libiconvOr*
Date: Mon, 09 Feb 2015 16:39:40 +0000
Message-ID: <6166.c73541396@nixpkgs.nixlore.dev>
In-Reply-To: <6166@nixpkgs.nixlore.dev>
References: <6166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6166#issuecomment-73541396
X-GitHub-Login: shlevy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also, as for "we make an effort to change that", in my years in the community I've seen many efforts to change our workflows as a group, many of which have been initiated by me, with pretty much no success. At this point, I don't believe anything that is not sustainable by one person doing something themselves is viable in the nix community. I'm willing to create these jobsets, verify they're working, and merge them in when they're ready for issues I'm directly invested in (though I'd prefer it if @rbvermaa or @edolstra would grant more people hydra perms). I'm not willing to wrangle staging, given that I think the model is completely broken and makes things harder than they should be for no compelling reason. So if the end result of this is that all of these changes have to go through staging, I have basically no confidence that it will get done in any kind of timely manner.
