From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Add support for `js-unknown-ghcjs` -- for 19.03
Date: Sun, 25 Aug 2019 17:49:23 +0000
Message-ID: <67359.c524649773@nixpkgs.nixlore.dev>
In-Reply-To: <67359@nixpkgs.nixlore.dev>
References: <67359@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67359#issuecomment-524649773
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think let's do `js-unknown-ghcjs` or `js-unknown-none` then. If/when the emscripten part is done we can switch, but this is most correct for the GHCJS that is released today. (I can't say I'm wild about enscrypten is its such a big hack that will definitely increase the number of things to worry about and maintain.) I wouldn't worry about what GNU Config does; I rewrote large swaths of it (http://git.savannah.gnu.org/cgit/config.git/log/?qt=author&q=John+Ericson) and am on good terms with the maintainer wrt upstreaming things.

CC @matthewbauer? I want your opinions before I do anything here.
