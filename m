From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cannot override options with type of `attrs`
Date: Sun, 25 Dec 2022 21:08:36 +0000
Message-ID: <85508.c1364738650@nixpkgs.nixlore.dev>
In-Reply-To: <85508@nixpkgs.nixlore.dev>
References: <85508@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/85508#issuecomment-1364738650
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Keep in mind the tradeoffs of `lazyAttrsOf` though (see docs). There's also `attrsOf raw` though which is similar
