From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] autorepeat module: init
Date: Fri, 26 Feb 2016 22:40:07 +0000
Message-ID: <13474.c189513292@nixpkgs.nixlore.dev>
In-Reply-To: <13474@nixpkgs.nixlore.dev>
References: <13474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13474#issuecomment-189513292
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have to admit I just skimmed `man Xorg.conf` for Autorepeat functionality (and didn’t find anything). Also, I’m kind of scared of the xorg config.

Is there an advantage by putting it in the config? I’d wager the xorg server has no support for reloading the config without a restart.
