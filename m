From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixpkgs unstable breaks stackage 7.XX
Date: Fri, 15 Dec 2017 11:40:51 +0000
Message-ID: <32704.c351985575@nixpkgs.nixlore.dev>
In-Reply-To: <32704@nixpkgs.nixlore.dev>
References: <32704@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/32704#issuecomment-351985575
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Personally, I would like to remove all ghc versions except for the last 3 major releases, i.e. 8.2.2, 8.0.2, and 7.10.3. Anything beyond that is madness, i.e. there is no healthy relationship between the amount of effort that's necessary to do it and the number of people who actually use any of that old code.

If anyone feels like maintaining additional releases and package sets, then I'd like that to occur in an overlay, but not in Nixpkgs itself.
