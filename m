From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Add option to automatically update the nix search cache
Date: Sat, 13 Oct 2018 23:23:54 +0000
Message-ID: <47225.c429583355@nixpkgs.nixlore.dev>
In-Reply-To: <47225@nixpkgs.nixlore.dev>
References: <47225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/47225#issuecomment-429583355
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Would that not assume one uses only a single channel?

It would correspond to whatever file you pass in ```nix search -f ...```. Obviously it could still fall back to non-cache in those cases.
