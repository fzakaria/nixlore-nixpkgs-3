From: "bendlas" <bendlas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Could not connect to wpa_supplicant: (nil) - re-trying
Date: Mon, 24 Aug 2020 08:53:20 +0000
Message-ID: <59959.c678999143@nixpkgs.nixlore.dev>
In-Reply-To: <59959@nixpkgs.nixlore.dev>
References: <59959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/59959#issuecomment-678999143
X-GitHub-Login: bendlas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I did disable the config adding back the lines, if necessary, works for me.

Thanks for verifying, that the config files can't easily be included. That sucks. Can we find a way to warn the user, though, if there's a `wpa_supplicant.conf`, that we're ignoring? Maybe a wrapper to `wpa_supplicant`, that would check for its presence and print something to stderr?
