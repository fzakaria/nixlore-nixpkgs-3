From: "AleXoundOS" <AleXoundOS@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] SDL_mixer: enable MikMod
Date: Sat, 22 Feb 2020 18:41:39 +0000
Message-ID: <80817.c589986026@nixpkgs.nixlore.dev>
In-Reply-To: <80817@nixpkgs.nixlore.dev>
References: <80817@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80817#issuecomment-589986026
X-GitHub-Login: AleXoundOS
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not sure whether this change does not affect other derivations which depend on `SDL_mixer`. I don't know how to test it.

Also, I've added MikMod support on a permanent basis. Perhaps, pingus is a rare case when MikMod support is needed for SDL_mixer. But a 8 KiB output increase doesn't seem to be a serious deal.

Testing with pingus. The music in the main menu (and when playing) is absent before the change. Music plays with the change applied.
