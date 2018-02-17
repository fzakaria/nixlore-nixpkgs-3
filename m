From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] apulse: 0.1.10 -> 0.1.11, add pressureaudio
Date: Sat, 17 Feb 2018 16:13:12 +0000
Message-ID: <35076.c366451506@nixpkgs.nixlore.dev>
In-Reply-To: <35076@nixpkgs.nixlore.dev>
References: <35076@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35076#issuecomment-366451506
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tested `mpv` and `cmus`, both work fine with this and with plain ALSA disabled. `firefox` gets "permission denied" errors, probably because of sandboxing. More debugging needed there.
Sharing in case anyone else wants to play with this.
