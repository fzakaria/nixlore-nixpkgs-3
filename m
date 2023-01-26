From: "Yeshey" <Yeshey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: system.autoUpgrade causes high cpu and memory load
Date: Thu, 26 Jan 2023 16:50:56 +0000
Message-ID: <77971.c1405300506@nixpkgs.nixlore.dev>
In-Reply-To: <77971@nixpkgs.nixlore.dev>
References: <77971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/77971#issuecomment-1405300506
X-GitHub-Login: Yeshey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Just to clarify: you're saying you don't want your system to update if any package isn't available in the cache, right?

I don't know nix enough to know what's possible or easy to implement or configure, but I'd say ideally it'd update packages that it finds in cache (or that are simply pre-built binaries?) and skip the ones it doesn't find instead of falling back to building them from source. 

A toggle or way to compleatly prevent the update if any package is not found in cache would also be a solution, but a less desireable one by my view

I imagine that this is also made worse because I'm on unstable

its also causing some embarrassment with falkes, because it is updating my lock file even without finishing the job.
