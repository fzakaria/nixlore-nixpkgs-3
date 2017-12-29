From: "catern" <catern@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] added 'An Anarchist FAQ' (AFAQ) package.
Date: Fri, 29 Dec 2017 17:45:01 +0000
Message-ID: <33141.c354477522@nixpkgs.nixlore.dev>
In-Reply-To: <33141@nixpkgs.nixlore.dev>
References: <33141@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33141#issuecomment-354477522
X-GitHub-Login: catern
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Using Nix to package/distribute books and non-technical documents could be interesting. If someone wants to experiment with it, they should do it in a separate repository of "Nixbooks" (possibly as a Nixpkgs overlay), and if it proves itself as useful, it could be merged into Nixpkgs. I think @oida should do that if they want to continue with this derivation.

The fact that this is a political work is a distraction; even if it wasn't political, it wouldn't make sense to merge, because it's not clear that it makes sense to distribute books through Nix at all. And if it turns out to make sense to distribute books through Nix, then the political content of the books would be irrelevant.
