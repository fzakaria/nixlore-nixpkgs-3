From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc/contributing: mention icons & themes folders
Date: Tue, 03 Dec 2019 19:08:13 +0000
Message-ID: <74376.c561311790@nixpkgs.nixlore.dev>
In-Reply-To: <74376@nixpkgs.nixlore.dev>
References: <74376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74376#issuecomment-561311790
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No, in my mind sound themes would be located under a dedicated `data/sounds` or `data/sound-themes`. ~~But there is none yet so it does not exist~~ (no there is at least sound-theme-freedesktop and it's under data/misc, still better than top-level misc)

Let's keep in mind that we want to document what's already done up to now. Our folder structure is already a little lax, but it's still better than everything in misc or `whatev/something/random/bleh` :)
The manual already says :

> When in doubt, consider refactoring the pkgs/ tree, e.g. creating new categories or splitting up an existing category

So when a PR will want to add a sound theme to nixpkgs, then we could suggest to the contributor to create a `data/sounds` arbo and locate it there.
