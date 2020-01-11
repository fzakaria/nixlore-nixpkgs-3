From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] firefoxPackages.tor-browser*, tor-browser-bundle: remove
Date: Sat, 11 Jan 2020 02:32:25 +0000
Message-ID: <77452.c573271581@nixpkgs.nixlore.dev>
In-Reply-To: <77452@nixpkgs.nixlore.dev>
References: <77452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77452#issuecomment-573271581
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Are there any users of firefoxPackages.tor-browser other than yourself?

Outside of SLNOS, I assume @joachifm is one such user, but other than that I don't think we have means to answer that question unless each user explicitly confesses. Unless Hydra now collects some statistics I'm not aware of.

In general, IMHO, firefoxPackages.tor-browser + uMatrix is the only sane web browser setup there currently is (reasonably secure, can reasonably resist fingerprinting, has proper origin isolation, can disable anything you want by default, including the newly Turing-complete CSS3 that can send results of computations to arbitrary servers via media queries, thus making it another arbitrary code interpreter in the browser, does not send stuff to any corporate servers, half the web MITMed by CloudFlare does not throw infinite Google CAPTCHAs at you, etc). I actually use it as my default browser, even when not using tor, because, IMHO, it's what firefox should have been.

So, if there are no other users of it in NixOS, which I doubt, given it worked perfectly okay and was updated within a week of upstream release for the previous 2.5 years, I can only shake my head in pity and regret at lost opportunities.
