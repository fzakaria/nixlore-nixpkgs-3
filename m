From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: qutebrowser doesn't start
Date: Tue, 13 Aug 2019 06:33:31 +0000
Message-ID: <65290.c520707617@nixpkgs.nixlore.dev>
In-Reply-To: <65290@nixpkgs.nixlore.dev>
References: <65290@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/65290#issuecomment-520707617
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @petabyteboy Cool, thanks. But doesn't that build the whole thing? Building a web browser like this takes several hours, no?

Not really: the engine (QtWebEngine) does, but the browser itself is just a relatively small collections of python scripts, so it's pretty fast. QtWebEngine, being part of the base Qt package set should always be cached, even if you modify qutebrowser.
