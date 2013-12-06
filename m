From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Update cogl to 1.9.6
Date: Fri, 06 Dec 2013 08:43:32 +0000
Message-ID: <1335.c29972100@nixpkgs.nixlore.dev>
In-Reply-To: <1335@nixpkgs.nixlore.dev>
References: <1335@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1335#issuecomment-29972100
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I see, that was the minimal version required by it. I think it's better to keep these, as they are the newest stable and they probably work in Arch. (Ehm, trying to google muffin together with cinnamon wasn't a good idea, but I found what it is soon ;-)

I tried building all direct dependants we have in nixpkgs, and I found no build failures, so the update should be fine.

You can re-open in case of problems (the referenced commit has been pushed atop x-updates).
