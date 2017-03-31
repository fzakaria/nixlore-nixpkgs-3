From: "jbaum98" <jbaum98@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: texlive: xelatex doesn't see fonts
Date: Fri, 31 Mar 2017 05:35:11 +0000
Message-ID: <24485.c290620466@nixpkgs.nixlore.dev>
In-Reply-To: <24485@nixpkgs.nixlore.dev>
References: <24485@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24485#issuecomment-290620466
X-GitHub-Login: jbaum98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My main goal is to be able to create the output PDF with only `nix-build`, so I guess I'm looking for a solution that works in a pure environment. I don't see why this shouldn't be possible in theory, as in it feels like this it is consistent with the "`nixpkgs` philosophy" that this would be a thing you could do.
