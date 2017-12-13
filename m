From: "Moredread" <Moredread@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] electrum: 2.9.3 -> 3.0.2
Date: Wed, 13 Dec 2017 21:46:20 +0000
Message-ID: <31470.c351535208@nixpkgs.nixlore.dev>
In-Reply-To: <31470@nixpkgs.nixlore.dev>
References: <31470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31470#issuecomment-351535208
X-GitHub-Login: Moredread
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@joachifm Thanks :)

I think it might be a good idea to backport it to the 17.09 channel, as pre-3.0 has problems with SegWit addresses? As the issue with QT/xcb didn't happen on the older channel, that shouldn't be a blocker.
