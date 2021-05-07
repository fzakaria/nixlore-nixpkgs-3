From: "YellowOnion" <YellowOnion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] edid-generator: init at unstable-2018-03-15
Date: Fri, 07 May 2021 11:19:10 +0000
Message-ID: <81200.c834281633@nixpkgs.nixlore.dev>
In-Reply-To: <81200@nixpkgs.nixlore.dev>
References: <81200@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81200#issuecomment-834281633
X-GitHub-Login: YellowOnion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Should this append "Modeline " to the front? it seems kind of redundant to specify it, only makes sense if you're parsing an xorg file.

Plus is there much reason to make/install the already included .bin files?

Maybe a flag `includeDefaults = true` would make sense.
