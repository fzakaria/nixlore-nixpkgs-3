From: "buckley310" <buckley310@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] vmware-horizon-client: init at 4.10.0-11053294
Date: Mon, 24 Aug 2020 18:23:31 +0000
Message-ID: <54260.c679289895@nixpkgs.nixlore.dev>
In-Reply-To: <54260@nixpkgs.nixlore.dev>
References: <54260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54260#issuecomment-679289895
X-GitHub-Login: buckley310
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@fabianhauser Basically I ended up suddenly needing smartcard support, which I could not get working. So I closed this, as i would not be using it, and switched to a dockerized version of the client.

However, the 8.0 release was huge. It is now simpler to package and all the features I need are working.
I actually wrote this less than a week ago and have been using it with no issues:
https://gist.github.com/buckley310/1ae362687cf4712209a094063cf726b2

I have not yet bothered to do a PR for it.
