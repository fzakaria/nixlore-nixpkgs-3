From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: A function to compose overlays?
Date: Thu, 18 Jan 2018 14:09:49 +0000
Message-ID: <33258.c358657187@nixpkgs.nixlore.dev>
In-Reply-To: <33258@nixpkgs.nixlore.dev>
References: <33258@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/33258#issuecomment-358657187
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

👎 on adding a function that's just a trivial fold over `composeExtensions`. I'd be in favor of extending the documentation of `composeExtensions` to point out this use-case, but adding yet another function to accomplish nothing that can't be accomplished already is not a good idea IMHO.
