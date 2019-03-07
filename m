From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: replacement of openssl with libressl with a overlay results in evaluation failures
Date: Thu, 07 Mar 2019 17:36:31 +0000
Message-ID: <56994.c470621997@nixpkgs.nixlore.dev>
In-Reply-To: <56994@nixpkgs.nixlore.dev>
References: <56994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/56994#issuecomment-470621997
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @oxij, while I am super intrigued by your proposal in #56227 (and to quote your own self, *If stuff like this isn't cool, then I don't know what is*!), would adding an ellipsis to `libressl`'s args list be completely unacceptable? That fix is nice and tiny.

Yes, adding an ellipsis or fake arguments to `libressl` with a comment explaining the purposes would be okay, IMO, but I feel like checking derivation name is a cleaner solution for the current nixpkgs, it can also be straightforwardly adapted to use-flags later.
