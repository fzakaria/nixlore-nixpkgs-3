From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unable to start kde
Date: Mon, 26 Mar 2018 23:56:10 +0000
Message-ID: <37720.c376349840@nixpkgs.nixlore.dev>
In-Reply-To: <37720@nixpkgs.nixlore.dev>
References: <37720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/37720#issuecomment-376349840
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>   started from sddm. I am not sure if this is just my machine or something's
>   wrong in nixpkgs.

I'm running unstable on both a workstation and laptop using KDE and there are issues so I doubt it's nixpkgs-specific.

Couuld you try to blow away /var/lib/sddm/.cache ?
