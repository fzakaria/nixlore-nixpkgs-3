From: "anderslundstedt" <anderslundstedt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Spotifyd service doesn't work
Date: Mon, 21 Oct 2019 23:35:37 +0000
Message-ID: <71362.c544751577@nixpkgs.nixlore.dev>
In-Reply-To: <71362@nixpkgs.nixlore.dev>
References: <71362@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/71362#issuecomment-544751577
X-GitHub-Login: anderslundstedt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> 2. `services.spotifyd.config = "just password and username set"`

Could you try without this? One should be able to connect to the service anyway if one is on the same network—at least that is how it works for me. I have never used this option so perhaps this option does not work as intended.

I am quite busy right now but could look more at this in a couple of days or so. Feel free to ping me in a week or so if the problem is not resolved and it seems like I have forgotten about it.
