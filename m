From: "gridaphobe" <gridaphobe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: liquid haskell can't find module
Date: Fri, 22 May 2015 15:44:49 +0000
Message-ID: <7945.c104695096@nixpkgs.nixlore.dev>
In-Reply-To: <7945@nixpkgs.nixlore.dev>
References: <7945@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/7945#issuecomment-104695096
X-GitHub-Login: gridaphobe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, I suspect the `liquid` binary needs to be wrapped similarly to `ghc` so the search paths are set correctly.
