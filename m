From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vnote: init at 2.5
Date: Wed, 29 May 2019 10:59:29 +0000
Message-ID: <61979.c496888915@nixpkgs.nixlore.dev>
In-Reply-To: <61979@nixpkgs.nixlore.dev>
References: <61979@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61979#issuecomment-496888915
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It appears that upstream `vnote` has no desktop item so you created one specially for nixpkgs using `makeDesktopItem`. If you made a PR against upstream `vnote` adding the generated desktop item then we wouldn't need to provide our own desktop item with nixpkgs in a future release, other distros would benefit from it, etc... These types of files really belong upstream.

But I really want to make it clear this isn't required, it's just an awesome extra step you could take if you were so inclined to do so.
