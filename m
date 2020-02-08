From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] firefoxPackages.tor-browser: 8.5.6 -> 9.0.4
Date: Sat, 08 Feb 2020 16:57:34 +0000
Message-ID: <77507.c583755208@nixpkgs.nixlore.dev>
In-Reply-To: <77507@nixpkgs.nixlore.dev>
References: <77507@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77507#issuecomment-583755208
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't even think building tor-browser from source ourselves is a good idea in first place.

There's so many fingerprinting side-channels, and I assume upstream is much better aware of these -  which is why I'd be extremely cautious with calling something `tor-browser` that isn't.
I have less problems with a "privacy-first and software-freedom friendly browser" (as something like Icecat + some patches could be), but that's not tor-browser, and shouldn't be called like this.
