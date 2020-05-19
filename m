From: "evils" <evils@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: sway: How to package the scripts in contrib/
Date: Tue, 19 May 2020 15:41:21 +0000
Message-ID: <87979.c630905688@nixpkgs.nixlore.dev>
In-Reply-To: <87979@nixpkgs.nixlore.dev>
References: <87979@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/87979#issuecomment-630905688
X-GitHub-Login: evils
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

an issue (in my opinion) with this approach is that there's barely 1.5 packages worth of stuff in contrib/  

and since grimshot seems fairly generic (going by the comments, just the window selection is sway specific) i wouldn't be surprised if that gets split off.

i'm mostly going along with the package set approach because of your concern that more stuff could appear, curiosity about how to deal with such matters  
and because with an alias, where the implementation sits is quite irrelevant.
