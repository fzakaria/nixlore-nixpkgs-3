From: "timbertson" <timbertson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gup: 0.5.5 -> 0.6.0 and extract src into JSON
Date: Wed, 04 Jan 2017 20:42:26 +0000
Message-ID: <21516.c270480930@nixpkgs.nixlore.dev>
In-Reply-To: <21516@nixpkgs.nixlore.dev>
References: <21516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21516#issuecomment-270480930
X-GitHub-Login: timbertson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is `src.nix` used anywhere?

Oops, not anymore. Removed, thanks.

> So nix-prefetch-src is likely to get renamed nix-prefetch-github in the long run, right?

Actually the opposite - I've been thinking this sort of scheme might be widely applicable for scriptable updates, so I'd eventually like it to support all kinds of repos (aided by a `type` property in the input JSON). For now I'd like to get this merged as a timbertson-special if that's OK, but I plan to raise the issue on the mailing list and see if there's general support for this approach.
