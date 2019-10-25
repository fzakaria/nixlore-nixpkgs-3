From: "wucke13" <wucke13@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: zerotierone doesn't leave networks if they are removed from nix config
Date: Fri, 25 Oct 2019 16:34:09 +0000
Message-ID: <61079.c546423813@nixpkgs.nixlore.dev>
In-Reply-To: <61079@nixpkgs.nixlore.dev>
References: <61079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/61079#issuecomment-546423813
X-GitHub-Login: wucke13
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That's a fair reasoning. I still dislike the idea of having any unnecessary impure functions. Maybe something like `bool mutableZerotierConfig` would be nice, but then again that introduces a lot of work for a small change. Making it clearer in the docs for sure isn't wrong.
