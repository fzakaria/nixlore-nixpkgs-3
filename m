From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: Unquote most URLs
Date: Sun, 09 Sep 2018 22:42:58 +0000
Message-ID: <46378.c419750417@nixpkgs.nixlore.dev>
In-Reply-To: <46378@nixpkgs.nixlore.dev>
References: <46378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46378#issuecomment-419750417
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I vote for doing the reverse. Let me reiterate the arguments against unquoted URIs I liked in the previous discussions:

- simpler nix language EBNF,
- `magnet:abc` should this be a function or a URI?
- Nix can't properly encode all URIs without quotes anyway, as noted above.
