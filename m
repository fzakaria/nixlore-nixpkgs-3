From: "ikervagyok" <ikervagyok@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: hydra not building - known issue, but no warning in manual for hydra
Date: Tue, 27 Dec 2016 23:03:12 +0000
Message-ID: <21424.c269395299@nixpkgs.nixlore.dev>
In-Reply-To: <21424@nixpkgs.nixlore.dev>
References: <21424@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21424#issuecomment-269395299
X-GitHub-Login: ikervagyok
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@joachifm: it is not - still, trying to install a software "by the book" and failing is bad. it's even worse, if we - the nix-guys, who are all about reproducable builds are unable to provide the best CI (hydra) in the world - can't install hydra... it's so bad, that i would love to skip the informal rule of "manuals are for the standards, not the workarounds" and state that it's WIP and we will fix it ASAP. 

Explanation: i tried to show people how cool this system is for university-applications and i couldn't set up my test instance. We suck hard at the moment and can't even be honest - that's sending people the worst possible message. also this issue is in my eyes just to show people who wont follow the hydra git and bugtracker, that we care and we will fix it one way or another.

sorry for the long post, but i think this important - not for people knowing their way around NixOS, but for the ones that want to try our tooling.
